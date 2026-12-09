{
  config,
  lib,
  inputs,
  ...
}:
with lib;

let
  cfg = config.services.freshrss;
in
{
  imports = [
    inputs.agenix.nixosModules.default
  ];

  config = mkIf cfg.enable {
    age.secrets = {
      freshrss-login-password = {
        file = ./login-password.age;
        owner = cfg.user;
      };
    };
  };
}
