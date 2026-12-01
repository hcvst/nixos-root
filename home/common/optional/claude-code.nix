# Claude Code (the CLI). Counterpart to nothing on the host side - this is a
# plain user program, enabled per host by importing it from home/<user>/<host>.nix.
#
# Pulled from nixpkgs-unstable rather than the pinned 25.11, deliberately:
#   - 25.11 carries 2.1.25 and stopped bumping at 2.1.140, while upstream ships
#     several releases a week. The binary shares ~/.claude with the desktop app's
#     own self-updating CLI, so a months-old version invites state format skew.
#   - claude-code is unfree, so Hydra never builds it: every version bump is a
#     local build that fetches ~135 MB from downloads.claude.ai. Expect a minute
#     or two after `nix flake update nixpkgs-unstable`.
#   - allowUnfree is set on this nixpkgs instance only, so the host's own
#     nixpkgs.config stays strict.
#
# `inputs` reaches this module via home-manager.extraSpecialArgs, set in
# hosts/common/home-manager.nix. The import below is lazy: hosts that do not
# import this file never instantiate a second nixpkgs.
{ inputs, pkgs, ... }:
let
  unstable = import inputs.nixpkgs-unstable {
    inherit (pkgs.stdenv.hostPlatform) system;
    config.allowUnfree = true;
  };
in
{
  programs.claude-code = {
    enable = true;
    package = unstable.claude-code;

    # `settings` is deliberately left unset. Home Manager would write
    # ~/.claude/settings.json as a read-only symlink into the store, and Claude
    # Code writes that file itself - /config, and "always allow" at user scope -
    # so those writes would fail. Declare it here only once the settings have
    # stopped changing. The same caveat does not apply to commands/agents/skills,
    # which are never edited from inside the CLI.
  };
}
