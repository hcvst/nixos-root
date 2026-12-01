# Third-party Home Manager modules used by every user, on every entry point.
#
# Imported twice, deliberately:
#   - hosts/common/home-manager.nix  -> home-manager.sharedModules (NixOS path)
#   - flake.nix                      -> homeConfigurations.hcvst   (standalone path)
#
# Add a module here and both paths pick it up; there is no second list to keep in step.
inputs: [
  inputs.sops-nix.homeManagerModules.sops
  inputs.nix-index-database.homeModules.default
]
