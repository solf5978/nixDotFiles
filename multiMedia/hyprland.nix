{ config, lib, pkgs, inputs, ... }:

{
  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };
    # nvidia.modesetting.enable = true;
    # nvidia.package = config.boot.kernelPackages.nvidiaPackages.legacy_470;
    # nvidia.powerManagement.enable = false;
  };
  programs.hyprland = {
    # Also Enable xdg-desktop-portal-hyprland
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
    package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    # make sure to also set the portal package, so that they are in sync
    portalPackage = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
  };
  
  environment.systemPackages = with pkgs; [
    # Support For Proprietary Driver From Nvidia 
    # pkgs.egl-wayland
    # Hyprland Defaults Terminal
    pkgs.kitty
    # Hyprland Eco-System Packages
    # pkgs.hyprpaper
    # pkgs.hyprpicker
    pkgs.hypridle
    pkgs.hyprlock
    # pkgs.hyprsunset
    pkgs.hyprpolkitagent
    # pkgs.hyprsysteminfo
    pkgs.hyprland-qt-support
    pkgs.hyprcursor
    pkgs.wl-clipboard
    # pkgs.hyprutils
    # pkgs.hyprlang
    # pkgs.hyprwayland-scanner
    # pkgs.hyprgraphics
    # pkgs.hyprland-qtutils
    # GUI For Setting Themes
    pkgs.nwg-look
  ];
  
  environment.sessionVariables = {
    WLR_DRM_DEVICES = "/dev/dri/card1";
    WLR_NO_HARDWARE_CURSORS = "1";
    NIXOS_OZONE_WL = "1";
  };

  services.displayManager = {
    enable = true;
    defaultSession = "hyprland";
  };
    
  security.polkit.enable = true;
  security.pam.services = {
    hyprlock = { };
  };
}
