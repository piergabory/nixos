{ config, inputs, lib, ... }:
with lib;

let
  lab = config.modules.homelab;
  cfg = config.services.plmail;
in
{
  imports = [
    inputs.plmail.nixosModules.default
    ./auth.nix
  ];

  config = mkIf cfg.enable {
    services.plmail = {
      environment = {
        APP_PUBLIC_URL = "https://mail.${lab.domain}";
        TRUSTED_PROXIES = "127.0.0.1,::1";
      };
      port = 18580;
      mercurePort = 18581;
    };

    services.nginx.virtualHosts."mail.${lab.domain}" = {
      enableACME = true;
      forceSSL = true;

      locations."/".proxyPass = "http://127.0.0.1:${toString cfg.port}";
      locations."/".extraConfig = ''
        proxy_buffering off;
        proxy_read_timeout 24h;
      '';
    };
  };
}
