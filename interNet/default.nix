{ config, pkgs, ...}:

{ 
  imports = 
    [
      ./netWorking.nix
    ];
  environment.systemPackages = with pkgs; [
    # Configure@HM
    
    # PackagesOnly
    pkgs.iftop
    pkgs.iperf 
    pkgs.nmap
    pkgs.socat
  ];
  programs = {
    iftop.enable = true;
  };
#  services = {
#    iperf3 = {
#      enable = true;
#      affinity = ;
#      bind = ;
#      debug = ;
#      port = ;
#      verbose = ;
#    };
#  }
}
