{ config, lib, ... }:
with lib;

{
  config = mkIf (config.services.plmail.enable && config.services.authentication.enable) {
    age.secrets.plmail-oidc.file = ./secrets/plmail-oidc.age;

    # Restart the login endpoint when the encrypted client secret changes.
    systemd.services.phpfpm-plmail.restartTriggers = [
      (builtins.path { path = config.age.secrets.plmail-oidc.file; name = "plmail-oidc.age"; })
    ];

    services.plmail = {
      environment = {
        OIDC_ISSUER = "https://${config.services.authentication.host}";
        OIDC_CLIENT_ID = "plmail";
        OIDC_BUTTON_LABEL = "Authelia";
      };
      secretsFile = config.age.secrets.plmail-oidc.path;
    };
  };
}
