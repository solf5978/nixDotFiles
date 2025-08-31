{ config, pkgs, inputs, ...}:

{ 
  imports = 
    [
      ./customFonts.nix
    ];
  environment.systemPackages = with pkgs; [
    # Configure@HM
    pkgs.fish
    pkgs.foliate
    pkgs.helix
    pkgs.kdePackages.dolphin
    pkgs.neovim
    pkgs.nodejs
    pkgs.rustup
    pkgs.vscode
    pkgs.wezterm
    pkgs.zed-editor
    # PackageOnly
    # pkgs.capacities
    pkgs.hakuneko
    pkgs.xarchiver

  ];
}
