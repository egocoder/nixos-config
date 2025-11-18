{ pkgs, ... }:

let
  gaps-plus = pkgs.writeScriptBin "gaps-plus" ''
    #!${pkgs.stdenv.shell}
    OUT_GAPS=$(hyprctl -j getoption general:gaps_out | ${pkgs.jq} -r '.custom')
    IN_GAPS=$(hyprctl -j getoption general:gaps_in | ${pkgs.jq} -r '.custom')
    modifier=15

    hyprctl --batch "\
      keyword general:gaps_in $((IN_GAPS + modifier));\
      keyword general:gaps_out $((OUT_GAPS + modifier));"
  '';

  gaps-minus = pkgs.writeScriptBin "gaps-minus" ''
    #!${pkgs.stdenv.shell}
    OUT_GAPS=$(hyprctl -j getoption general:gaps_out | ${pkgs.jq} -r '.custom')
    IN_GAPS=$(hyprctl -j getoption general:gaps_in | ${pkgs.jq} -r '.custom')
    modifier=15

    hyprctl --batch "\
      keyword general:gaps_in $((IN_GAPS - modifier));\
      keyword general:gaps_out $((OUT_GAPS - modifier));"
  '';

in
{
  home.packages = [
    gaps-plus
    gaps-minus
    pkgs.jq
    pkgs.gawk
  ];
}
