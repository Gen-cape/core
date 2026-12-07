{
  boot = {
    loader = {
      timeout = 1;
      limine = {
        enable = true;
        efiSupport = true;
        efiInstallAsRemovable = true;
        maxGenerations = 10;

        style = {
          wallpapers = [];
          interface = {
            helpHidden = true;
          };
        };
      };
    };

    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "boot.shell_on_fail"
      "loglevel=3"
      "rd.systemd.show_status=false"
      "rd.udev.log_level=3"
      "udev.log_priority=3"
    ];

    tmp.cleanOnBoot = true;
  };
}
