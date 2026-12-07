{pkgs, ...}: {
  services.printing = {
    enable = true;
    drivers = [pkgs.foo2zjs];
  };

  #hardware.printers = {
  #  ensurePrinters = [
  #    {
  #      name = "HP_Color_LaserJet_2600n";
  #      location = "Home";
  #      deviceUri = "usb://HP/Color%20LaserJet%202600n";
  #      model = "REPLACE_WITH_MODEL_FROM_LPINFO";
  #      ppdOptions = {
  #        PageSize = "A4";
  #      };
  #    }
  #  ];
  #  ensureDefaultPrinter = "HP_Color_LaserJet_2600n";
  #};
}
