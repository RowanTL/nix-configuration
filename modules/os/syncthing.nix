# Syncthing setup shared by all of my machines.
# Each host shares the Sync folder with every other device listed here.

{ lib, config, ... }:

let
  devices = {
    "rowan-laptop" = { id = "A7RRYYP-WIVWBB4-K5WZTCJ-GTLUNU3-HGEXABK-OPOO37D-GR5X3XN-LC4MCAT"; };
    "rowan-desktop" = { id = "UA3EZN4-6MVM676-4GOTJBU-KHDZRUT-TCMO4NO-Q7ZHNM5-ESXFTNX-I3VZCA7"; };
    "rowan-gaming" = { id = "BBPQ7A2-YUC3K3B-G5J24GN-GGNL3HX-CA3FSPU-CDYPJSK-HAU5GPU-2JLLEQ3"; };
  };

  # every device except this machine
  peers = lib.filterAttrs (name: _: name != config.networking.hostName) devices;
in
{
  options = {
    syncthing.enable
      = lib.mkEnableOption "enable syncthing shared between my machines";
  };

  config = lib.mkIf config.syncthing.enable {
    services.syncthing = {
      enable = true;
      openDefaultPorts = true;
      user = "rowan";
      dataDir = "/home/rowan/syncthing";
      configDir = "/home/rowan/.config/syncthing";
      settings = {
        devices = peers;
        folders = {
          "bvjky-kxgig" = {
            path = "/home/rowan/syncthing/Sync";
            devices = builtins.attrNames peers;
            # (?d) lets syncthing delete these when removing their parent folder
            ignorePatterns = [
              "(?d).venv"
              "(?d)venv"
              "(?d)node_modules"
              "(?d)target"
              # c/c++, make, cmake build output
              "(?d)build"
              "(?d)cmake-build-*"
              "(?d)CMakeFiles"
              "(?d)CMakeCache.txt"
              "(?d).cache"
              # elm
              "(?d)elm-stuff"
            ];
          };
        };
      };
    };
  };
}
