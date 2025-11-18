{ pkgs, ... }:

{
  bind = [
    "$mainMod, equal, exec, gaps-plus"
    "$mainMod, minus, exec, gaps-minus"
  ];
}
