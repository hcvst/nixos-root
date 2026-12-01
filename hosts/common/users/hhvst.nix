{
  pkgs,
  config,
  ...
}:
{
  imports = [ ../home-manager.nix ];

  users.users.hhvst = {
    isNormalUser = true;
    description = "Hans Heinrich von Stockhausen";
    shell = pkgs.zsh;
    extraGroups = [ "networkmanager" ];
    packages = with pkgs; [

    ];
  };

  programs.zsh.enable = true;

  home-manager.users.hhvst = import ../../../home/hhvst/${config.networking.hostName}.nix;
}
