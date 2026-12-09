{ config, lib, ... }:
with lib;

let
  lab = config.modules.homelab;
  cfg = config.services.freshrss;
  domain = "feeds.${lab.domain}";
in
{
  imports = [
    ./backup.nix
    ./secrets
  ];

  config = mkIf cfg.enable {
    services.freshrss = {
      webserver = "nginx";
      virtualHost = domain;
      baseUrl = "https://${domain}";
      defaultUser = "piergabory";
      passwordFile = config.age.secrets.freshrss-login-password.path;
      authType = "form";
      api.enable = true;
    };

    services.nginx.virtualHosts.${domain} = {
      forceSSL = true;
      enableACME = true;
    };
  };
}
