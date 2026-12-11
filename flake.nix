{
  description = "i use nix btw";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    impermanence.url = "github:nix-community/impermanence";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix.url = "github:Mic92/sops-nix";
    textfox.url = "github:adriankarlen/textfox";
    pipewire-screenaudio.url = "github:IceDBorn/pipewire-screenaudio";
    nix-flatpak.url = "github:gmodena/nix-flatpak";
    nix-minecraft.url = "github:Infinidoge/nix-minecraft";
    playit-nixos-module.url = "github:pedorich-n/playit-nixos-module";
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    {
      # Remember to set
      # environment.persistence."/persist".enable = false;
      # on a non-impermanent setup
      nixosConfigurations = {
        # Main
        starflower = nixpkgs.lib.nixosSystem rec {
          specialArgs = {
            inherit inputs;
            device = "/dev/nvme0n1";
            flake = "/persist/home/nyaur/.config/nixos";
          };
          modules = [
            ./hosts/starflower
            { home-manager.extraSpecialArgs = specialArgs; }
          ];
        };
        # Minecraft server
        graysteel = nixpkgs.lib.nixosSystem rec {
          specialArgs = {
            inherit inputs;
            device = "/dev/sda";
            flake = "/etc/nixos/nix-config";
          };
          modules = [
            ./hosts/graysteel
            { home-manager.extraSpecialArgs = specialArgs; }
          ];
        };
      };
      # For non-NixOS
      homeConfigurations = {
        # Main
        "nyaur@starflower" = home-manager.lib.homeManagerConfiguration {
          pkgs = nixpkgs.legacyPackages.x86_64-linux;
          extraSpecialArgs = { inherit inputs; };
          modules = [
            ./users/nyaur/starflower.nix
            { targets.genericLinux.enable = true; }
          ];
        };
      };
    };
}
