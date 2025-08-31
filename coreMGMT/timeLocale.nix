{ config, lib, pkgs, ... }:

{
  time.timeZone = "Asia/Taipei";
  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocales =
      [
        "en_GB.UTF-8/UTF-8"
        "en_US.UTF-8/UTF-8"
        "es_ES.UTF-8/UTF-8"
        "fr_FR.UTF-8/UTF-8"
        "ja_JP.UTF-8/UTF-8"
        "ko_KR.UTF-8/UTF-8"
        "zh_TW.UTF-8/UTF-8"
        "zh_TW/BIG5"
        "zh_TW.EUC-TW/EUC-TW"
    ];
    extraLocaleSettings = {
      LC_ADDRESS = "en_US.UTF-8";
      LC_IDENTIFICATION = "en_US.UTF-8";
      LC_MEASUREMENT = "en_US.UTF-8";
      LC_MONETARY = "en_US.UTF-8";
      LC_NAME = "en_US.UTF-8";
      LC_NUMBER = "en_US.UTF-8";
      LC_PAPER = "en_US.UTF-8";
      LC_TELEPHONE = "en_US.UTF-8";
      LC_TIME = "en_US.UTF-8";
    };    
  };
}
