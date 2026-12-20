{ config, ... }:
{
  services.nogon = {
    enable = true;
    configPath = "${config.home.homeDirectory}/.config/nogon/config.yaml";
  };
}
