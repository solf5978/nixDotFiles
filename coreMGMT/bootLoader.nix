{ config, lib, pkgs, inputs, ... }:

{ 
  boot = {
    kernelModules = [ "kvm-intel" ];
    kernelParams = [ "module_blacklist=i915" ];
    kernelPackages = pkgs.linuxPackages_latest;
    extraModulePackages = [ "nouveau" ];
    # For Support o' Graphic Card, It Supposed To Work
    # Keep This Driver For Reference Only
    # Will Use Nouveau Instead, As Legacy One Has Trouble w/ Wayland
    # extraModulePackages = [ config.boot.kernelPackages.nvidiaPackages.legacy_470 ];
   
    initrd = {
      kernelModules = [ ];
      availableKernelModules = [ "xhci_pci" "ahci" "nvme" "usb_storage" "usbhid" "sd_mod" "btrfs" ];
    }; 
    loader = {
      efi = {
        canTouchEfiVariables = true;
        #efiSysMountPoint = "/boot";
      };
     systemd-boot = {
       enable = true;
       editor = false;
       graceful = false;
      };
    };
    supportedFilesystems = [ "ntfs" "btrfs" ];
  };
  hardware = {
    cpu.intel.updateMicrocode = true;
    enableRedistributableFirmware = true;
  };
}

