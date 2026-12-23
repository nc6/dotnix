{ inputs, pkgs, ... }:

{
  home.packages = [
    inputs.bismuth.packages.${pkgs.stdenv.hostPlatform.system}.tui
  ];
}
