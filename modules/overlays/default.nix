final: prev: {
  rand-al'thor = final.callPackage ./brave.nix { };
  moiraine-sedai = final.callPackage ./claude.nix { };

  # gnome-keyring aborts if a client (e.g. zed at startup) sends OpenSession and
  # disconnects before the daemon handles it. The PAM-unlocked daemon dies, a
  # fresh locked one gets D-Bus activated, and every app then prompts for the
  # login password.
  gnome-keyring = prev.gnome-keyring.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [ ./gnome-keyring-open-session-crash.patch ];
  });

  # codegraph refuses to run on Node >= 25 (V8 turboshaft Zone OOM when it
  # compiles tree-sitter grammars, colbymchenry/codegraph#81), but nixpkgs
  # links it against the default nodejs-slim (26.x). Pin it to Node 22 LTS.
  codegraph = prev.codegraph.override { nodejs-slim = final.nodejs-slim_22; };

  # TEMPORARY: fastmcp 3.4.x's test_storage_data_structure snapshot predates the
  # mcp SDK's `issuer` field on OAuthClientInformationFull, so the test fails
  # (library behaviour is fine). Breaks mcp-nixos. Applied to every python
  # version via pythonPackagesExtensions (no interpreter rebuild), and only to
  # fastmcp < 4, so it goes inert once nixpkgs bumps to 4.x.
  # Remove once https://github.com/NixOS/nixpkgs/issues/607352 is fixed.
  pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (pyFinal: pyPrev: {
      fastmcp = pyPrev.fastmcp.overridePythonAttrs (old:
        prev.lib.optionalAttrs (prev.lib.versionOlder old.version "4") {
          disabledTests = (old.disabledTests or [ ]) ++ [ "test_storage_data_structure" ];
        });
    })
  ];
}
