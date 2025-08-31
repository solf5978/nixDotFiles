{ config, pkgs, ... }:

{
#  services.greetd = {
#    enable = true;
#    settings = {
#      default_session = {
#        command = "${pkgs.regreet}/bin/Hyprland";
#        user = "solf5978";
#      };
#    };
#  };
  
  programs.regreet = {
    enable = true;
  };
}  
