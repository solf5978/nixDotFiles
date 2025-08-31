{ config, pkgs, ...}:

{ 
  imports = 
    [
    ];

  environment.systemPackages = with pkgs; [
    # Configure@HM
    pkgs.btop
    pkgs.dunst
    # Package Only
    pkgs.android-file-transfer
    pkgs.android-tools
    pkgs.binutils
    pkgs.direnv
    pkgs.iotop
    pkgs.jq
    pkgs.kdePackages.filelight
    pkgs.libnotify
    pkgs.lsof
    pkgs.ltrace
    pkgs.ntfs3g
    pkgs.pciutils
    pkgs.rr
    pkgs.rsync
    pkgs.strace
    pkgs.sysstat
    pkgs.timeshift
    pkgs.usbutils
    pkgs.yq
    pkgs.zstd
  ];

  programs = { 
    iotop.enable = true;
    # @HM jq.enable = true;
    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };
    direnv = {
      enable = true;
    };
  };

  services = {
    sysstat = {
      enable = true;
      # collect-args = "1 1";
      # collect-frequency = "*:00/10";
    };
  };
}
