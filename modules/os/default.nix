{ pkgs, ... }:

{
  imports = [
    ./pass.nix
    ./tmux.nix
  ];

  config = {
    # cache to speed up package building
    nix.settings = {
      experimental-features = [ "nix-command" "flakes" ];

      substituters = [
        "https://nix-community.cachix.org"
      ];

      extra-substituters = [
        "https://noctalia.cachix.org"
        "https://rowantl.cachix.org"
      ];

      trusted-public-keys = [
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      ];

      extra-trusted-public-keys = [
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
        "rowantl.cachix.org-1:5KB4uXdOwQAP8DfToUiLQ5ks9GzuD94Y4fG7XUxiXiQ="
      ];

      trusted-users = [ "root" "@wheel" ];
    };

    environment.systemPackages = with pkgs; [
      pavucontrol
      ncdu
      wget
    ];
    pass.enable = true;
    tmux.enable = true;

    programs.nix-ld.enable = true;

    programs.nh = {
      enable = true;
      flake = "/home/rowan/nix-configuration";
    };
  };
}
