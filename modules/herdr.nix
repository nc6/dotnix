# herdr-core user settings (~/.config/herdr-core/config.toml).
{ config, ... }:
{
  xdg.configFile."herdr-core/config.toml".text = ''
    # Shell for new terminals and keep recovery.
    shell = ["${config.programs.nushell.package}/bin/nu"]
  '';
}
