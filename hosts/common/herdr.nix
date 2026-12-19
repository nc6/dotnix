# herdr-core: persistent terminals and coding agents (`hc`).
#
# Core is a per-user process listening on a Unix socket only. Other machines
# reach it over SSH (on the tailnet) via `hc machine add`, so nothing is
# opened on the network here.
{ pkgs, ... }:
{
  environment.systemPackages = [ pkgs.herdr-core ];

  # Keep nc's user manager (and the core it starts) running after logout, so
  # agents survive and remote machines can connect to them.
  users.users.nc.linger = true;
}
