# Home Manager wiring shared by every user module in hosts/common/users/.
#
# Imported by each of those rather than by common/global, because ultkv, ummhc and
# uhvhc skip common/global and go straight to the user modules. Importing it five
# times is fine - the module system deduplicates by path.
{ inputs, ... }:
{
  imports = [ inputs.home-manager.nixosModules.home-manager ];

  home-manager = {
    # Use the system's pkgs. Disables Home Manager's own nixpkgs.* options, so
    # overlays and nixpkgs.config have to be set on the host.
    useGlobalPkgs = true;

    # Install home.packages via users.users.<name>.packages, i.e. as part of the
    # system closure - no separate ~/.nix-profile to drift out of sync.
    useUserPackages = true;

    # Makes `inputs` available to home modules. Home Manager merges this with its
    # own extraSpecialArgs.nixosConfig.
    extraSpecialArgs = { inherit inputs; };

    sharedModules = import ../../home/common/shared-modules.nix inputs;
  };
}
