{ lib, config, pkgs, ... }:

# LibreWolf config: the everyday profile plus an `i2p` profile that routes all
# traffic through the local i2pd HTTP proxy, for browsing .i2p sites. The i2pd
# daemon itself is enabled in modules/os/i2pd.nix; on hosts without it the i2p
# profile exists but won't load anything. Launch it with
# `librewolf -P i2p --no-remote` or the "LibreWolf (I2P)" desktop entry.
let
  cfg = config.home-librewolf;
in
{
  options = {
    home-librewolf.enable
      = lib.mkEnableOption "enable custom librewolf config";
    home-librewolf.httpProxyPort = lib.mkOption {
      type = lib.types.port;
      default = 4444;
      description = "Port of the i2pd HTTP proxy on 127.0.0.1.";
    };
    home-librewolf.socksProxyPort = lib.mkOption {
      type = lib.types.port;
      default = 4447;
      description = "Port of the i2pd SOCKS proxy on 127.0.0.1.";
    };
    home-librewolf.defaultProfilePath = lib.mkOption {
      type = lib.types.str;
      default = "vy8d7u7i.default";
      description = ''
        Directory (relative to ~/.librewolf) of the existing everyday profile.
        Defining any profile makes home-manager own profiles.ini, so the
        existing profile has to be declared to keep it as the default.
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    programs.librewolf = {
      enable = true;
      settings = {
        "browser.toolbars.bookmarks.visibility" = "never";
      };
    };

    programs.librewolf.profiles = {
      default = {
        id = 0;
        isDefault = true;
        path = cfg.defaultProfilePath;
      };

      i2p = {
        id = 1;
        isDefault = false;
        settings = {
          # Manual proxy config. The HTTP proxy handles .i2p name resolution
          # (including the address book), so DNS never touches the clearnet.
          "network.proxy.type" = 1;
          "network.proxy.http" = "127.0.0.1";
          "network.proxy.http_port" = cfg.httpProxyPort;
          "network.proxy.ssl" = "127.0.0.1";
          "network.proxy.ssl_port" = cfg.httpProxyPort;
          "network.proxy.socks" = "127.0.0.1";
          "network.proxy.socks_port" = cfg.socksProxyPort;
          "network.proxy.socks_version" = 5;
          "network.proxy.socks_remote_dns" = true;
          # Keep the i2pd web console (127.0.0.1:7070) reachable directly.
          "network.proxy.no_proxies_on" = "localhost, 127.0.0.1";
          "network.proxy.allow_hijacking_localhost" = false;
          "network.proxy.failover_direct" = false;

          # .i2p sites are plain http; LibreWolf enables HTTPS-only by default.
          "dom.security.https_only_mode" = false;
          "dom.security.https_only_mode_ever_enabled" = false;
          "dom.security.https_first" = false;

          # Treat "foo.i2p" typed in the URL bar as a host, not a search.
          "browser.fixup.domainsuffixwhitelist.i2p" = true;
          "keyword.enabled" = false;

          # Don't leak the real IP or resolve anything outside the proxy.
          "media.peerconnection.enabled" = false;
          "network.dns.disablePrefetch" = true;
          "network.prefetch-next" = false;
          "network.predictor.enabled" = false;
          "network.http.speculative-parallel-limit" = 0;
          "network.trr.mode" = 5;
          "browser.urlbar.speculativeConnect.enabled" = false;
          "browser.send_pings" = false;
          "geo.enabled" = false;

          # No JavaScript. Also stops script-based fingerprinting and IP leaks.
          "javascript.enabled" = false;

          # Land on the i2pd console.
          "browser.startup.homepage" = "http://127.0.0.1:7070";
          "browser.startup.page" = 1;
        };
      };
    };

    xdg.desktopEntries.librewolf-i2p = {
      name = "LibreWolf (I2P)";
      genericName = "Web Browser";
      comment = "Browse .i2p sites through the local i2pd proxy";
      exec = "${lib.getExe pkgs.librewolf} -P i2p --no-remote %U";
      icon = "librewolf";
      terminal = false;
      categories = [ "Network" "WebBrowser" ];
    };
  };
}
