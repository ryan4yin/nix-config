{ lib, ... }:
{
  # Monthly scrub of every btrfs filesystem; errors show up in node_btrfs_device_errors_total.
  # Start between 04:00 and 05:00, after the 01:30-03:45 backup window (docs/BACKUP.md):
  # nixpkgs' AccuracySec of 1d could otherwise place it anywhere in the day.
  services.btrfs.autoScrub = {
    enable = true;
    interval = "*-*-01 04:00:00";
  };
  systemd.timers."btrfs-scrub@".timerConfig.AccuracySec = lib.mkForce "1h";

  # Record machine-check, PCIe AER and memory errors; exported to VictoriaMetrics by
  # modules/nixos/base/monitoring.nix. Its database lives in the preserved /var/lib.
  hardware.rasdaemon.enable = true;

  # rasdaemon stores one row per event and never deletes any, so a PCIe link that floods corrected
  # errors grows its database without bound (WA-057 in docs/WORKAROUNDS.md). Drop them in the
  # kernel instead: the filter stays on rasdaemon's own trace instance, and the kernel still
  # counts them in each device's `aer_dev_correctable`. Severity 2 is AER_CORRECTABLE.
  systemd.services.rasdaemon.preStart = ''
    instance=/sys/kernel/tracing/instances/rasdaemon
    mkdir -p "$instance"
    if [ -e "$instance/events/ras/aer_event/filter" ]; then
      echo 'severity != 2' > "$instance/events/ras/aer_event/filter"
    fi
  '';
}
