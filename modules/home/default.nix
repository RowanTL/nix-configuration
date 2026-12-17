{ pkgs, system, inputs, ... }:

# Thanks to this tutorial
# https://nixos-and-flakes.thiscute.world/nixos-with-flakes/start-using-home-manager
{
  imports = [
    ./ide/helix.nix
    ./git.nix
    ./claude.nix
    ./ssh.nix
    ./shell.nix
    ./librewolf.nix
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  home.packages = with pkgs; [
    fastfetch
    signal-desktop
    inputs.serein.packages.${system}.default
    # temporary: switch to pkgs.godot_4_8 once nixos-unstable has it
    inputs.nixpkgs-godot.legacyPackages.${system}.godot_4_8

    # archives
    zip
    xz
    unzip
    p7zip

    # misc
    file
    which
    tree
    gnused
    gnutar
    gawk
    zstd
    gnupg
    bluetuith
    vlc

    nix-output-monitor

    # productivity
    glow # markdown previewer in terminal

    # system tools
    sysstat
    lm_sensors # for `sensors` command
    ethtool
    pciutils # lspci
    usbutils # lsusb
    unixtools.net-tools

    # global language servers
    nil

    # Office suite
    craft-fonts
    corefonts # Times New Roman and other Microsoft core fonts (unfree)
    wordcraft
    gridcraft
  ];

  xdg.mimeApps.enable = true;
  xdg.configFile."mimeapps.list".force = true;
  xdg.mimeApps.associations.added = {
    "x-scheme-handler/claude-cli" = "claude-code-url-handler.desktop";
  };
  xdg.mimeApps.defaultApplications = {
    "x-scheme-handler/discord" = "cz.viceverse.serein.desktop";
    "x-scheme-handler/sgnl" = "signal.desktop";
    "x-scheme-handler/signalcaptcha" = "signal.desktop";
    "x-scheme-handler/http" = "librewolf.desktop";
    "x-scheme-handler/https" = "librewolf.desktop";
    "text/html" = "librewolf.desktop";
    "video/mp4" = "vlc.desktop";
    "x-scheme-handler/claude-cli" = "claude-code-url-handler.desktop";
  };

  # Enable my custom configs
  home-helix.enable = true;
  home-git.enable = true;
  home-claude.enable = true;
  home-ssh.enable = true;
  home-shell.enable = true;
  home-librewolf.enable = true;
}
