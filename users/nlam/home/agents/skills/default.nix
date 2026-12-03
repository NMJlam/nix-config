# Skills linked into ~/.claude/skills: upstream ones from flake inputs (flake.nix), plus our own
# kept as plain directories next to this file (every subdirectory here is a skill).
{ lib, inputs, ... }:

let
  skills = {
    socratic-tutor = "${inputs.janestreet-skills}/socratic-tutor";
    # pstack calls these but ships them in cursor-team-kit, which isn't in the Claude marketplace.
    deslop = "${inputs.cursor-plugins}/cursor-team-kit/skills/deslop";
    control-cli = "${inputs.cursor-plugins}/cursor-team-kit/skills/control-cli";
    control-ui = "${inputs.cursor-plugins}/cursor-team-kit/skills/control-ui";
    # grill-me only runs /grilling.
    grill-me = "${inputs.mattpocock-skills}/skills/productivity/grill-me";
    grilling = "${inputs.mattpocock-skills}/skills/productivity/grilling";
  };

  # Elephant-Goldfish Model (egm-*) and any other skill we write ourselves.
  local = lib.mapAttrs (name: _: ./. + "/${name}") (
    lib.filterAttrs (_: type: type == "directory") (builtins.readDir ./.)
  );
in
{
  home.file = lib.mapAttrs' (
    name: source: lib.nameValuePair ".claude/skills/${name}" { inherit source; }
  ) (skills // local);
}
