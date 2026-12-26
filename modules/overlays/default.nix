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
}
