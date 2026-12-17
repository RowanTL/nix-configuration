{ lib, config, ... }:

{
  options = {
    i2pd.enable
      = lib.mkEnableOption "enable custom i2pd config";
  };

  config = lib.mkIf config.i2pd.enable {
    # Defaults enable the web console (127.0.0.1:7070), the HTTP proxy
    # (127.0.0.1:4444) and the SOCKS proxy (127.0.0.1:4447).
    services.i2pd.enable = true;
  };
}
