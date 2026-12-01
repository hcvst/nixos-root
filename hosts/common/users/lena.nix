{
  pkgs,
  ...
}:
{
  imports = [ ../home-manager.nix ];

  users.users.lena = {
    isNormalUser = true;
    description = "Lena von Stockhausen";
    shell = pkgs.zsh;
    extraGroups = [ "networkmanager" ];
    packages = with pkgs; [
      blockbench
      firefox
      prismlauncher
      stone-kingdoms
      lenmus
      widelands
      libreoffice-qt
    ];
  };

  programs.zsh.enable = true;

  home-manager.users.lena =
    { ... }:
    {
      home.packages = [ ];
      programs.zsh.enable = true;

      # The state version is required and should stay at the version you
      # originally installed.
      home.stateVersion = "23.11";
    };
}
