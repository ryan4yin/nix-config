{
  myvars,
  pkgs,
  ...
}:
let
  idleMinutes = 150;
in
{
  services.autosuspend = {
    enable = true;
    # nixpkgs' pytest hook misses docutils for test_ext_autosuspend.py.
    package =
      (pkgs.autosuspend.override {
        withDocs = false;
        withMan = false;
      }).overridePythonAttrs
        (old: {
          nativeCheckInputs =
            (old.nativeCheckInputs or [ ])
            ++ (with pkgs.python3Packages; [
              sphinx
              docutils
            ]);
        });
    settings = {
      interval = 60;
      idle_time = idleMinutes * 60;
      suspend_cmd = "${pkgs.systemd}/bin/systemctl suspend";
    };
    checks = {
      Sessions = {
        class = "LogindSessionsIdle";
      };
      Load = {
        threshold = 1.0;
      };
      # ASR listens on 18080.
      Asr = {
        class = "ActiveConnection";
        ports = toString myvars.ports.aquamarineAsr;
      };
      # llama-swap/Strata: 63081 is the proxy, 65002 the direct backend.
      Inference = {
        class = "ActiveConnection";
        ports = "63081,65002";
      };
      # MagPie API and web UI: 63083 and 63084.
      MagPie = {
        class = "ActiveConnection";
        ports = "63083,63084";
      };
    };
  };

  # Wake the host from S3 every morning. systemd's WakeSystem arms the RTC via
  # the kernel alarmtimer, so it resumes a suspended host but cannot power on a
  # shut-down one.
  systemd.services.wake-daily = {
    description = "Morning wake of aquamarine";
    serviceConfig.Type = "oneshot";
    script = "true";
  };
  systemd.timers.wake-daily = {
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnCalendar = "*-*-* 08:30:00";
      AccuracySec = "1s";
      WakeSystem = true;
    };
  };
}
