{ inputs, ... }:
{
  imports = [ inputs.snes.homeModules.snfm ];

  programs.snfm = {
    enable = true;

      settings = {
        default_rom_directory = ".sni";
  
      rom_destination_rules = {
        sm_rando = {
          name_patterns = [
            "Item Randomizer *"
            "VARIA_Randomizer_*"
            "*finntyph*"
            "*map-rando*"
            "DASH_*"
            "combo*"
            "P1_finn_*"
          ];

          destinations = [
            { name = "default"; path = "/Randomiser"; }
            { name = "AM2R"; path = "/msu/smam2r_msu1"; rom_name = "smam2r_msu1.sfc"; }
            { name = "Cult of the Lamb MSU"; path = "/msu/smcotlv2_msu1"; rom_name = "smcotlv2_msu1.sfc"; }
          ];
        };
      };
    };
  };
}
