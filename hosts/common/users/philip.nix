{
  pkgs,
  config,
  ...
}:
{
  imports = [ ../home-manager.nix ];

  users.users.philip = {
    isNormalUser = true;
    description = "Philip Correia";
    shell = pkgs.zsh;
    extraGroups = [ ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJGhJOygYNbqV5Abju/yhynTITZFAnoZbwvmZh9/XZpg"
    ];
    packages = with pkgs; [

    ];
  };

  programs.zsh.enable = true;

  home-manager.users.philip = import ../../../home/philip/${config.networking.hostName}.nix;
}
