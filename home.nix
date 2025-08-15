{ config, pkgs, ... }: {
  home-manager.useGlobalPkgs  = true;
  home-manager.users.aviv = {
    home.stateVersion = "25.05";
    # home.backupFileExtension = "backup"; 
    home.packages = with pkgs; [
      # hyprland
      # waybar
      # hyprpaper
      # hyprpicker
      # hyprpicker-wayland
      # hyprpicker-qt6
      # hyprpicker-gtk4
      # hyprpicker-gtk3
      # hyprpicker-qt5
      # wayland-utils
      # wl-clipboard
      # grim
      # slurp
      # swaybg
      # swayidle
      # swaylock-effects
    ];

    home.file.".config/hypr" = {
      source = ./config/hypr;
      force = true;
      recursive = true; 
    };

    home.file.".config/waybar" = {
      source = ./config/waybar;
      force = true;
      recursive = true; 
    };
  };
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1"; # Improves compatibility for some apps in Wayland
    XDG_SESSION_TYPE = "wayland";
    XDG_CURRENT_DESKTOP = "Hyprland";
    QT_QPA_PLATFORM = "wayland";
    SDL_VIDEODRIVER = "wayland";
    QT_STYLE_OVERRIDE = "adwaita-dark";
    WAYBAR_DEBUG= "1";
  };
} 