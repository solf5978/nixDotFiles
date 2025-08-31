{ config, pkgs, ... }:

{ 
  environment.systemPackages = with pkgs; [
    # GNU Core Utilities
    # List All The Essentials
    # pkgs.coreutils
    pkgs.curl 
    #pkgs.tar
    #pkgs.less
    #pkgs.findutils
    #pkgs.diffutils
    #pkgs.grep
    #pkgs.sed
    #pkgs.gawk
    #pkgs.util-linux
    #pkgs.procp-ng
    pkgs.rsync
    # Alternative
    # Rust ReWrite Version
    # Github -> uutils/coreutils
    pkgs.uutils-coreutils
    # Cat Clone w/ Syntax HighLighting & Git Integration
    # Github -> sharkdp/bat
    pkgs.bat
    # Smart CD Command
    # Github -> ajeetdsouza/zoxide
    pkgs.zoxide
    # Tools Around Fiddling w/ Dates
    # Source -> Fresse.Org
    pkgs.dateutils
    # Colour Supported Replacement o' LS
    # Github -> eza-community/eza
    pkgs.eza
    # Simple Alternative To Find
    pkgs.fd
    # Terminal UI For Git
    pkgs.gitui
    # Benchmarking Tool
    pkgs.hyperfine
    # Search In Plain Text & Documents
    # Github -> phiresky/ripgrep
    pkgs.ripgrep
    pkgs.ripgrep-all
    # Command Line Fuzzy Finder
    # Github -> lotabout/skim
    pkgs.skim
    # Code Counting Tools
    pkgs.tokei
    # Disk Utilities
    # Github -> muesli/duf
    pkgs.duf
    # Github -> bootandy/dust
    pkgs.du-dust
  ];
}
