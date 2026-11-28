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
    ./../../modules/home/ide/zed.nix
    ./../../modules/home/prismlauncher.nix
    ./../../modules/home/obs.nix
    ./../../modules/home/ide/vscode.nix
    ./../../modules/home/de/sway.nix
  ];

  # Enable my custom configs
  # others are enabled in modules/home/default.nix
  home-zed.enable = true;
  home-prismlauncher.enable = true;
  home-obs.enable = true;
  home-vscode.enable = true;
  home-sway.enable = true;

  home.username = "rowan";
  home.homeDirectory = "/home/rowan";

  home.packages = with pkgs; [
    goofcord
    rand-al'thor
    # libreoffice-fresh
    blender
    godot
  ];

  programs.bash = {
    enable = true;
    enableCompletion = true;
  };

  # need to scale my stuff
  services.kanshi = {
    enable = true;
    settings = [
      {
        profile = {
          name = "main";
          outputs = [
            {
              criteria = "eDP-1";
              scale = 1.0;
              status = "enable";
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
