{ inputs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      inputs.xremap.nixosModules.default
    ];
  
  hardware.bluetooth.enable = true;
}
