{ config, lib, ... }:
with lib;

let
  cfg = config.services.freshrss;
in
{
  config = mkIf cfg.enable {
    services.restic.backups.freshrss = {
      inherit (config.services.backups) repository passwordFile pruneOpts;
      initialize = true;

      timerConfig = config.services.backups.timerConfig // {
        OnCalendar = "04:40";
      };

      paths = [ cfg.dataDir ];
      extraBackupArgs = [
        "--tag freshrss"
        "--one-file-system"
      ];
    };
  };
}
