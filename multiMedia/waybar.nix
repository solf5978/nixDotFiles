{ config, lib, pkgs, ... }:

{
  programs.waybar = {
    enable = true;
    # package = pkgs.waybar;
    # systemd.target = "graphical-session.target";
  };
}
