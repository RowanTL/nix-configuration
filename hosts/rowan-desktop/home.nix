{
  pkgs,
  ...
}:

# Thanks to this tutorial
# https://nixos-and-flakes.thiscute.world/nixos-with-flakes/start-using-home-manager
{
  imports = [
    ./../../modules/home
    ./../../modules/home/git.nix
    ./../../modules/home/ssh.nix
    ./../../modules/home/de/sway.nix
    ./../../modules/home/ide/zed.nix
    ./../../modules/home/prismlauncher.nix
    ./../../modules/home/obs.nix
    ./../../modules/home/ide/vscode.nix
    ./../../modules/home/steam.nix
  ];

  # Enable my custom configs
  # others are enabled in modules/home/default.nix
  home-sway.enable = true;
  home-zed.enable = true;
  home-prismlauncher.enable = true;
  home-obs.enable = true;
  home-vscode.enable = true;
  home-steam.enable = true;

  # sway refuses to start on the nvidia driver without this. Needed here as well
  # as in configuration.nix, since the greeter's session runs whichever sway is in PATH.
  wayland.windowManager.sway.extraOptions = [ "--unsupported-gpu" ];

  home.username = "rowan";
  home.homeDirectory = "/home/rowan";

  home.packages = with pkgs; [
    rand-al'thor
  ];

  programs.bash = {
    enable = true;
    enableCompletion = true;
  };

  services.kanshi = {
    enable = true;
    settings = [
      {
        profile = {
          name = "main";
          outputs = [
            {
              criteria = "DP-3";
              scale = 1.0;
              status = "enable";
              mode = "1920x1080@143.855Hz";
              position = "0,0";
              adaptiveSync = true;
            }
            {
              criteria = "DP-2";
              scale = 1.0;
              status = "enable";
              # 1366x768 isn't in this monitor's mode list; screen capture of it
              # fails with "Invalid stride", which breaks flameshot/grim
              mode = "1280x720";
              position = "-720,0";
              transform = "270";
            }
            {
              criteria = "HDMI-A-1";
              scale = 1.0;
              status = "enable";
              mode = "1920x1080@60Hz";
              position = "1920,0";
              transform = "90";
            }
          ];
        };
      }
    ];
  };

  # This value determines the home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update home Manager without changing this value. See
  # the home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "25.11";
}
