{ config, lib, pkgs, inputs, ... }:

{ 
  imports = 
    [
      ./bootLoader.nix
      ./coreUtils.nix
      ./fileSystems.nix
      ./nixServices.nix
      ./timeLocale.nix
    ];
}
