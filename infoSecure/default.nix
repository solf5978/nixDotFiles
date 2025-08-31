{ config, ... }:

{
  security = {
    sudo.enable = true;
   # pam.loginLimits = [
   #   { domain = "*"; type = "soft"; item = "memlock"; value = "524288"; }
   #   { domain = "*"; type = "hard"; item = "memlock"; value = "524288"; }
   # ];
    rtkit.enable = true;
  };
}
