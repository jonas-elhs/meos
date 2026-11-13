{pkgs, ...}: {
  systemd.user.services.auto-hibernation = {
    description = "Hibernation after 20 minutes";

    wantedBy = ["default.target"];

    serviceConfig = {
      Type = "simple";

      ExecStart = pkgs.writeShellScript "auto-hibernation" ''
        set -eu

        notify() {
          ${pkgs.libnotify}/bin/notify-send --urgency=critical --expire-time=$2 "Automatic hibernation" "Hibernation in $1!" || true
        }

        while true; do
          sleep 900 # 15 min
          notify "5 minutes" 10000

          sleep 240 # 19 min
          notify "1 minute" 10000

          sleep 30 # 19 min, 30 s
          notify "30 seconds" 10000

          sleep 20 # 19 min, 50 s
          notify "10 seconds" 5000

          sleep 5 # 19 min, 55 s
          notify "5 seconds" 5000

          sleep 5 # 20 min
          ${pkgs.systemd}/bin/systemctl hibernate
        done
      '';

      Restart = "no";
    };
  };
}
