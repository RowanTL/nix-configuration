{ pkgs, inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/os # basic configuration nice for all systems
    ../../modules/os/bluetooth.nix
    ../../modules/os/greeters/noctalia-greeter.nix
    ../../modules/os/steam.nix
    ../../modules/os/de/sway.nix
    ../../modules/os/syncthing.nix
    ../../modules/os/i2pd.nix
  ];
  syncthing.enable = true;
  i2pd.enable = true;

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  fileSystems."/mnt/storage" =
    { device = "/dev/disk/by-uuid/7f0a653d-9588-480e-821e-3f6299624521";
      fsType = "ext4";
      options = [ "nofail" "exec" ];
    };

  # custom kernel for gaming
  # boot.kernelPackages = pkgs.linuxPackages_zen;
  boot.kernelPackages = pkgs.linuxPackages_xanmod_latest;

  networking.hostName = "rowan-desktop";

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  bluetooth.enable = true;
  noctalia-greeter.enable = true;
  steam.enable = true;
  sway.enable = true;

  # kde so I can play TF2
  services.desktopManager.plasma6.enable = true;

  # Keep KWallet from claiming org.freedesktop.secrets under Plasma, so
  # gnome-keyring is the only Secret Service in both sway and KDE. Otherwise
  # brave (--password-store=gnome-libsecret) gets a different encryption key
  # per session and loses its saved logins/cookies on every switch.
  environment.etc."xdg/kwalletrc".text = ''
    [org.freedesktop.secrets]
    apiEnabled=false
  '';

  # Set your time zone.
  time.timeZone = "America/Chicago";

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

  users.users.rowan = {
    isNormalUser = true;
    description = "rowan";
    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
    ];
    # packages = with pkgs; [];
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    #  wget
    distrobox
    uhk-agent
    inputs.blender-cuda.packages.${pkgs.stdenv.hostPlatform.system}.blender-with-cuda-unstable
  ];
  services.udev.packages = [ pkgs.uhk-udev-rules ];

  # nvidia settings, rtx 2080 ti
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  hardware.nvidia = {
    modesetting.enable = true;
    open = true;
    # Keep VRAM across suspend so sway comes back without corruption
    powerManagement.enable = true;
  };
  # sway refuses to start on the nvidia driver without this
  programs.sway.extraOptions = [ "--unsupported-gpu" ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  programs.gnupg.agent = {
    enable = true;
    #   enableSSHSupport = true;
  };




  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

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
