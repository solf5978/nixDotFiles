{ config, pkgs, ... }:

{
  imports = 
    [
      ./dunst.nix
    ];

  home.username = "solf5978";
  home.homeDirectory = "/home/solf5978";
  home.packages = with pkgs; [
    pkgs.aria2
    pkgs.glow
    pkgs.nix-output-monitor
    pkgs.nnn
    pkgs.spacedrive
  ];
  
  programs.git.enable = true;
  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      aws_disabled = true;
      line_break.disabled = true;
      gcloud.disabled = true;
    };
  };
  wayland.windowManager.hyprland.enable = true;
  wayland.windowManager.hyprland.settings = {
    # monitor = name, resolution, position, scale
    monitor = [ 
                "Unknown-1, disable" 
                "HDMI-A-1, 2560x1440@60, 0x0, 1, bitdepth, 10, cm, auto"
                "HDMI-A-2, 2560x1440@60, -2560x0, 1, bitdepth, 10,  cm, auto"
                # FallBack RUle
                " , preferred, auto, 1"
              ]; 
    workspace = [
      "1,monitor:HDMI-A-1,default:true"
      "6,monitor:HDMI-A-2,default:true"
    ];
    exec-once = [
      "dunst"
      "waybar"
      "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP"
      "systemctl --user start hyprpolkitagent"
      #"systemctl --user enable --now hyprpolkitagent.service"
      "systemctl --user enable --now hypridle.service"
      
    ];
    # MOD LIST -> SHIFT CAPS CTRL/CONTROL /ALT MOD2 MO3 SUPER/WIN/LOGO/MOD4 MOD5

    "$mod" = "SUPER";
    bind =
      [
        "$mod, F, exec, firefox"
        "$mod, W, exec, kitty"
        "$mod, Q, killactive"
        ", Print, exec, grimblast copy area"
        "$mod, left, workspace, 1"
        "$mod, right, workspace, 2"
      ];
     # ++ (
     #    bind = $mod, left, workspace , 1
     #    bind = $mod, right, workspace, 6
        # workspaces
        # binds $mod + [shift +] {1..9} to [move to] workspace {1..9}
#        builtins.concatLists (builtins.genList (i:
#
#            let ws = i + 1;
#            in [
#              "$mod, code:1${toString i}, workspace, ${toString ws}"
#              "$mod SHIFT, code:1${toString i}, movetoworkspace, ${toString ws}"
 #           ]
 #         )
 #         9)
      #);
  };
  home.stateVersion = "25.05";
}
