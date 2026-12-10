# Strathfield rental tracker (github:NMJlam/rentals). A timer fetches Domain listings into SQLite;
# Datasette serves it at rentals.<domain> behind Cloudflare Access. One-off: delete this file, its
# import and the flake input once the lease is signed. After a push to rentals, run
# `nix flake update rentals` before rebuilding.
{
  config,
  inputs,
  pkgs,
  ...
}:

let
  domain = config.homelab.domain;
  src = inputs.rentals;
  db = "/var/lib/rentals/rentals.db"; # Datasette names the database after the file: keep "rentals"

  fetch = pkgs.rustPlatform.buildRustPackage {
    pname = "rentals";
    version = "0.1.0";
    inherit src;
    cargoLock.lockFile = "${src}/Cargo.lock";
  };

  # asgi-csrf is marked broken: its multipart upload parsing fails on python-multipart >= 0.0.26
  # (simonw/asgi-csrf#38). This Datasette only serves reads, so that code never runs.
  datasette = pkgs.python3Packages.datasette.override {
    asgi-csrf = pkgs.python3Packages.asgi-csrf.overridePythonAttrs (old: {
      doCheck = false;
      meta = old.meta // {
        broken = false;
      };
    });
  };
in
{
  # One fixed user for both services, so both can open the SQLite file.
  users.users.rentals = {
    isSystemUser = true;
    group = "rentals";
  };
  users.groups.rentals = { };

  sops.secrets.domain-api-key = { };

  systemd.services.rentals-fetch = {
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    serviceConfig = {
      Type = "oneshot";
      TimeoutStartSec = "10min"; # a hung request would otherwise block every later run
      User = "rentals";
      StateDirectory = "rentals";
      ExecStart = "${fetch}/bin/rentals ${db}";
      LoadCredential = "domain-api-key:${config.sops.secrets.domain-api-key.path}";
    };
  };

  # The homelab's clock is UTC, so the schedule names its timezone.
  systemd.timers.rentals-fetch = {
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnCalendar = "*-*-* 09,12,17:00:00 Australia/Sydney";
      Persistent = true; # catch up on a run missed while the machine was off
    };
  };

  # Not immutable mode (-i), so new rows show up. --create covers the time before the first fetch.
  systemd.services.rentals-datasette = {
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      User = "rentals";
      StateDirectory = "rentals";
      ExecStart = "${datasette}/bin/datasette serve ${db} --create --metadata ${src}/datasette/metadata.yml --host 127.0.0.1 --port 8001"; # port 8001 stays closed in the firewall
      Restart = "on-failure";
    };
  };

  # Public entry point: Cloudflare Access in front of the tunnel is the only login.
  services.traefik.dynamicConfigOptions.http = {
    routers.rentals = {
      rule = "Host(`rentals.${domain}`)";
      entryPoints = [ "public" ];
      service = "rentals";
    };
    services.rentals.loadBalancer.servers = [ { url = "http://127.0.0.1:8001"; } ];
  };
}
