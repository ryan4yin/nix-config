# For cache-only provisioning, pass this file directly to disko. The host flake includes the system disk too.
{
  disko.devices.disk.aqua-cache = {
    type = "disk";
    device = "/dev/disk/by-id/nvme-Asgard_AN3.0_512GNVMe-M.2_80_202208270346";
    content = {
      type = "gpt";
      partitions.cache = {
        size = "100%";
        content = {
          type = "luks";
          name = "aquacache";
          initrdUnlock = true;
          settings.crypttabExtraOpts = [
            "nofail"
            "headless=true"
            "x-systemd.device-timeout=10s"
          ];
          extraFormatArgs = [
            "--type luks2"
            "--label aqua-cache"
          ];
          content = {
            type = "btrfs";
            mountpoint = "/cache";
            mountOptions = [
              "compress=no"
              "noatime"
              "nodev"
              "nosuid"
              "noexec"
              "nofail"
              "x-systemd.device-timeout=15s"
            ];
          };
        };
      };
    };
  };
}
