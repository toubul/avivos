{
  description = "AvivOS";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    hyprland.url = "github:hyprwm/Hyprland";
    home-manager.url = "github:nix-community/home-manager";
  };
  outputs = { self, nixpkgs, hyprland, home-manager }: 
  let system = "x86_64-linux"; 
  in {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
        ./hardware-configuration.nix
        ./gpu-configuration.nix
        home-manager.nixosModules.home-manager
        ./home.nix
        {
          programs.hyprland = {
            enable = true;
            package = hyprland.packages.${system}.hyprland;
            portalPackage = hyprland.packages.${system}.xdg-desktop-portal-hyprland;
          };
        }
      ];
    };
  };
}
