{ pkgs, extraSources ? {}, ... }:

{
  imports = [
    (import ./headless.nix)
    (import ../../modules/1password.nix)
    (import ../../modules/bismuth.nix)
    (import ../../modules/hyprland)
    (import ../../modules/opencode)
    (import ../../modules/i3status-rs.nix)
    (import ../../modules/rofi.nix)
    (import ../../modules/voxtype.nix)
    (import ../../modules/vscode)
    (import ../../modules/wezterm)
  ];

  home.packages = with pkgs; [

    # Passwords
    _1password-cli
    _1password-gui

    # 3D Printing
    # openscad
    orca-slicer

    # Web stuff
    fluffychat
    google-chrome
    spotify
    signal-desktop
    telegram-desktop
    # Disabled due to CVE-2023-5217
    # zotero

    # AI tools
    claude-code
    # gemini-cli
    # mistral-vibe

    # Development tools
    zeal

    # Graphics
    kdePackages.gwenview
    zathura

    # Latex
    ghostscript

    # Organisation
    logseq

    # R
    R

    # System
    alsa-utils
    bluetuith
    cachix
    desktop-file-utils
    feh
    hoard
    libnotify
    libsecret
    mosh
    networkmanagerapplet
    nvd
    p7zip
    pavucontrol
    pinentry-rofi
    upterm
    udiskie
    wally-cli
    xdg-utils
  ];

  programs.ssh =
    let
      onePassPath = "~/.1password/agent.sock";
    in
    {
      enable = true;
      enableDefaultConfig = false;
      settings = {
        "*" = {
          AddKeysToAgent = "no";
          Compression = true;
          ControlMaster = "auto";
          ControlPath = "'~/.ssh/master-%r@%n:%p'";
          ControlPersist = "60";
          ForwardAgent = false;
          HashKnownHosts = true;
          IdentitiesOnly = false;
          ServerAliveInterval = 60;
          IdentityAgent = "${onePassPath}";
        };
        "github.com" = {
          HostName = "github.com";
          IdentitiesOnly = true;
          IdentityFile = [ "~/.ssh/personal-ed25519.pub" ];
        };
        "github-shielded.com" = {
          HostName = "github.com";
          IdentitiesOnly = true;
          IdentityFile = [ "~/.ssh/Shielded.pub" ];
        };
      };
    };

  services.keybase.enable = true;

  home.keyboard.layout = "eu";

}
