# Herdr desktop app. It starts and talks to the local herdr-core; remote
# machines are reached through that core.
{ pkgs, ... }:
{
  imports = [ ./herdr.nix ];

  environment.systemPackages = [ pkgs.herdr-desktop ];

  # Telemetry is on by default.
  environment.sessionVariables.HERDR_TELEMETRY = "0";
}
