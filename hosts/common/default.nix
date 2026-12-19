{...}:
{
  imports =
    [ ./audio.nix
      # Include cachix caches
      ./cachix.nix
      ./fonts.nix
      ./greeter.nix
      # Herdr app and herdr-core
      ./herdr-desktop.nix
      ./keyring.nix
      ./nix.nix
      ./packages.nix
      # Build on and substitute from manwe
      ./remote-builder.nix
      ./udev.nix
      ./users.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  hardware.graphics = {
    enable = true;
  };

  hardware.i2c.enable = true;

  # Allow configuring of logitech peripherals
  hardware.logitech.wireless.enable = true;

  networking = {
    networkmanager.enable = true;
    nameservers = [
      # MagicDNS
      "100.100.100.100"
      "1.1.1.1"
      "8.8.8.8"
    ];
    search = [ "mammoth-nominal.ts.net" ];
  };

  # Select internationalisation properties.
  i18n = {
    defaultLocale = "en_GB.UTF-8";
  };

  # Needed to run Sway under home-manager
  security.polkit.enable = true;
  security.rtkit.enable = true;

  # Needed to run hyprlock under home-manager. Fingerprint auth is handled by
  # hyprlock itself (via fprintd D-Bus) in parallel with the password, so keep
  # pam_fprintd out of this stack or PAM blocks waiting on the finger first.
  security.pam.services.hyprlock.fprintAuth = false;

  # Needed for hyprland
  programs.hyprland.enable = true;

  # Manage the Wayland session (hyprland) via UWSM so it gets bound into
  # graphical-session.target, xdg-desktop-autostart.target, etc. The session
  # entry itself is defined in greeter.nix.
  programs.uwsm.enable = true;

  # For network diagnostics
  programs.mtr.enable = true;

  # Enable dconf
  programs.dconf.enable = true;

  # Needed for screen sharing
  services.dbus.enable = true;
  xdg.portal = {
    enable = true;
    wlr.enable = true;
    config.common.default = "*";
  };

  services.openssh.enable = true;
  services.fwupd.enable = true;

  # tailscale
  services.tailscale.enable = true;
}
