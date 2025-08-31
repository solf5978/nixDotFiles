{ config, lib, pkgs, inputs, ... }:

{
  imports =
    [
    ];
  
  # Explicitly Disable Which No Need

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    substituters = [ "https://hyprland.cachix.org" ];
    trusted-substituters = [ "https://hyprland.cachix.org" ];
    trusted-public-keys = ["hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="];
  };

  nixpkgs.config = {
    allowUnfree = true;
    # nvidia.acceptLicense = true;
  };
  
  services = {
    dbus.enable = true;
    openssh = {
      enable = true;
      settings = {
        X11Forwarding = true;
        PermitRootLogin = "no";
        PasswordAuthentication = false;
      };
      openFirewall = true;
    };
    resolved.enable = true;
  };
 
  users = {
    defaultUserShell = "/run/current-system/sw/bin/fish";
    users.solf5978 = {
    isNormalUser = true;
    extraGroups = [ "audio" "networkmanager" "plugdev" "video" "wheel" ]; # Enable ‘sudo’ for the user.
    uid = 1000;
    };
  };
  
  environment.systemPackages = with pkgs; [
    pkgs.git
    pkgs.nox
    pkgs.vim
    pkgs.wget
  ];

  system.stateVersion = "25.05";
  system.autoUpgrade.enable = false;

}

