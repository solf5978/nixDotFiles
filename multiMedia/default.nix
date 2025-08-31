{ config, pkgs, inputs, ... }:

{ 
  imports = 
    [
      ./hyprland.nix
      ./regreet.nix
      ./pipewire.nix
      ./waybar.nix
    ];
  environment.systemPackages = with pkgs; [
    # Configure@HM
    pkgs.feh
    pkgs.ffmpeg
    pkgs.grimblast
    pkgs.obs-studio
    pkgs.swww
  ];
}
