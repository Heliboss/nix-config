{ config, pkgs, ... }: {
  home.packages = with pkgs; [
    swaynotificationcenter
  ];

  home.file = {
    ".config/swaync".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.sessionVariables.FLAKE}/users/nyaur/programs/graphical/hyprland/swaync/config";
  };
}
