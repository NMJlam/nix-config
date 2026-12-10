{
  inputs = {
    # One nixpkgs for every machine; nix-darwin and home-manager use the matching release branches.
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    nix-darwin.url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    home-manager.url = "github:nix-community/home-manager/release-26.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # Claude Code tracks npm releases within the hour; nixpkgs stable lags behind.
    # Not following our nixpkgs so the claude-code.cachix.org binaries still match.
    claude-code.url = "github:sadjow/claude-code-nix";

    # Skills linked straight from upstream's default branch (users/nlam/home/agents/skills); `nix flake update` takes the new HEAD.
    janestreet-skills = {
      url = "github:janestreet/agent_skills/master";
      flake = false;
    };
    cursor-plugins = {
      url = "github:cursor/plugins";
      flake = false;
    };
    mattpocock-skills = {
      url = "github:mattpocock/skills";
      flake = false;
    };

    # Installs Homebrew itself on the MacBook (nix-darwin's homebrew.* only manages packages).
    nix-homebrew.url = "github:zhaofengli/nix-homebrew";

    # Decrypts the homelab's committed secrets at activation; values never reach /nix/store.
    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";

    # Rental tracker source, built in machines/homelab/apps/rentals.nix.
    rentals = {
      url = "github:NMJlam/rentals";
      flake = false;
    };
  };

  outputs =
    { nixpkgs, ... }@inputs:
    let
      mkSystem = import ./lib/mksystem.nix { inherit inputs; };
    in
    {
      nixosConfigurations.homelab = mkSystem "homelab" {
        system = "x86_64-linux";
        user = "nlam";
      };

      darwinConfigurations.macbook = mkSystem "macbook" {
        system = "aarch64-darwin";
        user = "nlam";
        # username = ""  NOTE: configure for a new user other than "nlam"
        darwin = true;
      };

      # `nix fmt`
      formatter.aarch64-darwin = nixpkgs.legacyPackages.aarch64-darwin.nixfmt-tree;
      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree;
    };
}
