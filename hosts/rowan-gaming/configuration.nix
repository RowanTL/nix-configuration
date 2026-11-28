{ pkgs, lib, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/os # basic configuration nice for all systems
    ../../modules/os/power.nix
    ../../modules/os/bluetooth.nix
    ../../modules/os/steam.nix
    ../../modules/os/de/sway.nix
    ../../modules/os/greeters/noctalia-greeter.nix
    ../../modules/os/virtualization.nix
    ../../modules/os/syncthing.nix
  ];
  syncthing.enable = true;
  power.enable = true;
  # TLP defaults to the "performance" platform profile on AC, which makes the
  # Dell firmware run the fans near max. Use "balanced" and let clocks scale.
  services.tlp.settings = {
    PLATFORM_PROFILE_ON_AC = "balanced";
    CPU_SCALING_GOVERNOR_ON_AC = lib.mkForce "schedutil";
  };
  bluetooth.enable = true;
  steam.enable = true;
  sway.enable = true;
  noctalia-greeter.enable = true;
  virtualization.enable = true;

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking = {
    hostName = "rowan-gaming";
    networkmanager = {
      enable = true;
      wifi = {
        macAddress = "random";
        scanRandMacAddress = true;
      };
      ethernet.macAddress = "random";
      settings.connection = {
        "ipv4.dhcp-send-hostname" = false;
        "ipv6.dhcp-send-hostname" = false;
      };
    };
  };

  # Set your time zone.
  time.timeZone = "America/Chicago";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.rowan = {
    isNormalUser = true;
    description = "rowan";
    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
      "input"
    ];
  };

  nixpkgs.config.allowUnfree = true;
  environment.systemPackages = with pkgs; [
    uhk-agent
  ];
  services.udev.packages = [ pkgs.uhk-udev-rules ];

  # amd gpu (amdgpu kernel driver, loaded early for a smooth boot)
  services.xserver.videoDrivers = [ "amdgpu" ];
  hardware.amdgpu.initrd.enable = true;
  hardware.graphics = {
    enable = true;
    enable32Bit = true; # 32-bit support for steam/games
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  programs.gnupg.agent = {
    enable = true;
    #   enableSSHSupport = true;
  };


  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?

}
