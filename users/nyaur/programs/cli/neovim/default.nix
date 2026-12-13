{ config, pkgs, ... }:
{
  imports = [ ./vale.nix ];

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    sideloadInitLua = true;
    extraPackages = with pkgs; [
      gcc
      fd
      ripgrep
      fzf
      wget
      gnumake
      tree-sitter
      go
      nodejs
      python3
      nixd
    ];
  };

  home.file = {
    ".config/nvim".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.sessionVariables.FLAKE}/users/nyaur/programs/cli/neovim/config";
  };

  home.persistence."/persist" = {
    directories = [
      ".local/state/nvim"
      ".local/share/nvim"
    ];
  };
}
