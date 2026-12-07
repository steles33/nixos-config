{pkgs, ...}: {
  services.printing = {
    enable = true;
    drivers = [pkgs.foo2zjs];
  };

  hardware.printers = {
    ensurePrinters = [
      {
        name = "HP_Color_LaserJet_2600n";
        location = "Home";
        deviceUri = "socket://192.168.178.41:9100";
        model = "HP-Color_LaserJet_2600n.ppd.gz";
        ppdOptions = {
          PageSize = "A4";
        };
      }
    ];
    ensureDefaultPrinter = "HP_Color_LaserJet_2600n";
  };
}
