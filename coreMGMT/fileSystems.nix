{ config, lib, pkgs, modulesPath, ... }:

{
  imports =
    [ (modulesPath + "/installer/scan/not-detected.nix")
    ];

  fileSystems."/" =
    { device = "/dev/disk/by-uuid/a75446f4-f477-4f6d-aaea-2b5a17e6bd4b";
      fsType = "btrfs";
      options = [ "subvol=@" "noatime" "compress=zstd" "discard=async" "autodefrag" ];
    };

  fileSystems."/home" =
    { device = "/dev/disk/by-uuid/43e71166-6d04-4d77-bfde-54f25327125b";
      fsType = "btrfs";
      options = [ "subvol=@home" "noatime" "compress=zstd" "discard=async" "autodefrag" ];
    };

  fileSystems."/.configVol" =
    { device = "/dev/disk/by-uuid/a75446f4-f477-4f6d-aaea-2b5a17e6bd4b";
      fsType = "btrfs";
      options = [ "subvol=@.configVol" "noatime" "compress=zstd" "discard=async" "autodefrag" ];
    };

  fileSystems."/var/log" =
    { device = "/dev/disk/by-uuid/a75446f4-f477-4f6d-aaea-2b5a17e6bd4b";
      fsType = "btrfs";
      options = [ "subvol=@records" "noatime" "compress=zstd" "discard=async" "autodefrag" ];
    };

  fileSystems."/nix" =
    { device = "/dev/disk/by-uuid/a75446f4-f477-4f6d-aaea-2b5a17e6bd4b";
      fsType = "btrfs";
      options = [ "subvol=@nix" "noatime" "compress=zstd" "ssd" "discard=async" ];
    };

  fileSystems."/.swapVol" =
    { device = "/dev/disk/by-uuid/a75446f4-f477-4f6d-aaea-2b5a17e6bd4b";
      fsType = "btrfs";
      options = [ "subvol=@.swapVol" "noatime" "compress=no" "nodatacow" ];
    };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/41A9-3411";
      fsType = "vfat";
      options = [ "fmask=0077" "dmask=0077" "defaults" ];
    };

  swapDevices = [ { device = "/.swapVol/swapfile"; size = 8 * 1024; } ];

}
