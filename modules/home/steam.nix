{ inputs, lib, config, pkgs, ... }:

let
  heavyAnimations = pkgs.fetchzip {
    url = "https://gamebanana.com/dl/1227659";
    extension = "zip";
    hash = "sha256-SKRbhCHhhpwxDfLdN9E6ViPP2nfrwdLuCnOnUPJxtRI=";
    stripRoot = false;
  };
  # no-hats-bgum: removes cosmetics. Its author says not to
  # preload no_hats_bgum.vpk, so it goes straight into custom/ below instead of
  # through programs.tf2-preload, which repacks every VPK it is given.
  noHats = pkgs.fetchzip {
    url = "https://gamebanana.com/dl/1928418";
    extension = "zip";
    hash = "sha256-0DonSPv1YgXVmwzISA2CQu5InFzvU56ocBAHtJubTr0=";
    stripRoot = false;
  };
in
{
  imports = [ inputs.tf2-nix.homeManagerModules.default ];

  options = {
    home-steam.enable
      = lib.mkEnableOption "enable home steam configuration";
  };

  config = lib.mkIf config.home-steam.enable {
    programs.mastercomfig = {
      enable = true;
      preset = "medium";
      addons = [ "flat-mouse" "no-pyroland" "no-tutorial" "null-canceling-movement" ];

      # I'm on colemak so need different keybindings
      binds = {
        w = "Move Forward";
        a = "Move Left";
        r = "Move Back";
        s = "Move Right";
        p = "Reload weapon";
        d = "Taunts";
        f = "Call MEDIC!";
        t = "Inspect";
        g = "Chat message";
        j = "Team message";
        l = "Party message";
        k = "Explode (self)";
        m = "Open loadout";
        q = "Last weapon used";
        "0" = "Weapon slot 10";
        "1" = "Weapon slot 1";
        "2" = "Weapon slot 2";
        "3" = "Weapon slot 3";
        "4" = "Weapon slot 4";
        "5" = "Weapon slot 5";
        "6" = "Weapon slot 6";
        u = "Open Map information";
        v = "Push to Talk";
        space = "Jump";
        tab = "Show scoreboard";
        escape = "cancelselect";
        b = "Spy: Last Disguise";
        z = "Voice Menu 1";
        x = "Voice Menu 2";
        c = "Voice Menu 3";
        "-" = "cl_decline_first_notification";
        "=" = "cl_trigger_first_notification";
        e = "Kill (self)";
        i = "Drop";
        shift = "Duck";
        mouse1 = "Primary attack";
        mouse2 = "Secondary attack";
        mouse3 = "Special attack";
        mouse4 = "Action Slot";
        mouse5 = "Special attack";
        mwheelup = "Previous weapon";
        mwheeldown = "Next weapon";
        uparrow = "Loadout A";
        leftarrow = "Loadout B";
        downarrow = "Loadout C";
        rightarrow = "Loadout D";
        "[" = "say this is also a bind";
        "]" = "say this is a bind";
        "`" = "toggleconsole";
        "," = "changeclass";
        "." = "changeteam";
      };

      autoexec = ''
        sensitivity 1.1
        zoom_sensitivity_ratio 0.55
      '';

      crosshairs = {
        weapons = {
          tf_weapon_rocketlauncher_directhit = "dot";
        };
        scale.soldier = 20;
      };
    };

    programs.budhud = {
      enable = true;
    };

    # Bowless huntsman: https://gamebanana.com/mods/654496
    programs.tf2-preload = {
      enable = true;
      vpks = {
        bazaar-bargain.source = "${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/1569713";
          extension = "zip";
          hash = "sha256-ktryD9NHPOYuiKh4ibVxyqsk+LOA1DtgD1HXBBhJ8+8=";
          stripRoot = false;
        }}/pg3d_bonesniper.vpk";
        original.source = "${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/1178453";
          extension = "rar";
          nativeBuildInputs = [ pkgs.unar ];
          hash = "sha256-oPwNfPpaB2XcH2krKs7Nrimp2Klk9lAj5R8iSBPIZo4=";
          stripRoot = false;
        }}/download/googly_eyesontheside.vpk";
        grenade-launcher.source = "${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/1439662";
          extension = "zip";
          hash = "sha256-GuwYqMk1YzUa/kX+gz469GDcH+J8khSy7JwRgUHxnmM=";
          stripRoot = false;
        }}/pg3d_mines_launcher.vpk";
        stickybomb-launcher.source = "${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/1439043";
          extension = "zip";
          hash = "sha256-2bvvGOCukYs9OzMhYweYoQqcXXvGZTFvm7lIYpKkyU4=";
          stripRoot = false;
        }}/pg3d_demoman_stickybomb.vpk";
        # Old rocket and sticky jumper models
        # The archive is a single VPK, so fetchzip gives the file itself
        old-rocket-sticky-jumper.source = "${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/1043055";
          extension = "zip";
          hash = "sha256-w9Cix/GkVSNUJ4hcNb/gYknRGXShCAbBQjLdWl2DKYo=";
          stripRoot = false;
        }}";
        machina.source = "${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/1668109";
          extension = "zip";
          hash = "sha256-CQ3gFdA4QPtpMtS9sIpyAVd/zCU5fB4aj9n6qu5+ObQ=";
          stripRoot = false;
        }}/pg3d_comet_machina.vpk";
        hitmans-heatmaker.source = "${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/1822817";
          extension = "zip";
          hash = "sha256-/3uUCI/QuxMHBkCtMirDo2pqa3mEzPfjiiNYk2i4E5Q=";
          stripRoot = false;
        }}/pg3d_black_label.vpk";
        direct-hit.source ="${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/1819008";
          extension = "zip";
          hash = "sha256-Cd5/bP41uzw/Qd28GaJY5Qe4urwxvpnH3tXsWrmdPFM=";
          stripRoot = false;
        }}/pg3d_stinger_directhit.vpk";
        escape-plan.source = "${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/1230943";
          extension = "zip";
          hash = "sha256-2AuXybrTDOhosoYobbBsWHekOmoPUJcjNhGlPfUdxUk=";
          stripRoot = false;
        }}/elfi_minecraft_pickaxe_escape_plan_V2.vpk";
        eyelander.source = "${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/1318793";
          extension = "zip";
          hash = "sha256-cTYpOT5bbVIbLA8TSJzZppto//uHYSgE8s0yto6ok7Y=";
          stripRoot = false;
        }}/kb claymore.vpk";
        gunboats.source = "${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/1750684";
          extension = "zip";
          hash = "sha256-yXli7mnmuFkwVcRWNtGpyPhZjURJzetnCtYCUUY0jRo=";
          stripRoot = false;
        }}/GunboatsToLoafers/GunboatsToLoafers_Pink as Hell.vpk";
        mantreads.source = "${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/1036415";
          extension = "rar";
          nativeBuildInputs = [ pkgs.unar ];
          hash = "sha256-rKi/+2v9DPKuebZe3Q+IfxVrnpc9+cICwQzgHlg9oWQ=";
          stripRoot = false;
        }}/DRIPTREADS.vpk";
        market-gardener.source = "${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/1240416";
          extension = "zip";
          hash = "sha256-2V5eCOLt/UXJQx808pxD5vvCkVVm69tQezKsf4YT10k=";
          stripRoot = false;
        }}/elfi_minecraft_diamond_shovel_market_gardener V1.vpk";
        skullcutter = {
          source = "${pkgs.fetchzip {
            url = "https://gamebanana.com/dl/194733";
            extension = "zip";
            hash = "sha256-vmHmn2id8rUu2ZEJ7a4OOebh7ikiCiyV8x0ZnRryKmU=";
            stripRoot = false;
          }}/pendulumer_skullcutter_replace.vpk";
          # The game moved this weapon to models/workshop since the mod was made
          relocate = {
            "models/weapons/c_models/c_battleaxe" = "models/workshop/weapons/c_models/c_battleaxe";
            "materials/backpack/weapons/c_models/c_battleaxe" = "materials/backpack/workshop/weapons/c_models/c_battleaxe";
          };
        };

        # Witch Hunter skin, made for the Baby Face's Blaster. Put it on the scattergun.
        witch-hunter-scattergun = {
          source = "${pkgs.fetchzip {
            url = "https://gamebanana.com/dl/1860856";
            extension = "zip";
            hash = "sha256-wX6ZxrypXSjYj8YHjhgGMjBpmTWJ+KEhUOqLilWvhJc=";
            stripRoot = false;
          }}/pg3d_witch_hunter";
          rename = {
            "models/workshop/weapons/c_models/c_pep_scattergun/c_pep_scattergun" = "models/weapons/c_models/c_scattergun";
            "materials/backpack/workshop/weapons/c_models/c_pep_scattergun/c_pep_scattergun" = "materials/backpack/weapons/c_models/c_scattergun";
          };
        };

        # Crit and mini-crit text above players' heads, in a different font
        crit-text.source = "${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/1917615";
          extension = "zip";
          hash = "sha256-ZHguyoKmiV2JJoOSDRTflmn9LZhfoJ7Uty8X4iLPaY0=";
          stripRoot = false;
        }}/SMW Crits.vpk";

        # Removes unusual effects. Part of the noHats download, but this one
        # is fine to preload.
        no-unusuals.source = "${noHats}/no_hats_bgum_master/no_unusuals.vpk";

        # First person animations, using the 70 FOV versions to match my
        # viewmodel_fov
        sniper-animations.source = "${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/428381";
          extension = "zip";
          hash = "sha256-FjAJG8f7qV3eS0QOFREX2LTWgVLVwdwashcLNxiEQVA=";
          stripRoot = false;
        }}/Sniper FP Anim Overhaul.vpk";
        engineer-animations.source = "${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/873373";
          extension = "zip";
          hash = "sha256-zSGsozh5Gkc0lHuxD4oRDcT68Ybk0xI3vHr8saVqLM4=";
          stripRoot = false;
        }}/Engy.vpk";
        medic-animations.source = "${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/520054";
          extension = "zip";
          hash = "sha256-xA0zNnhVM1miMP6fANn3p1saRhuCl31qw9UyLOh21Uw=";
          stripRoot = false;
        }}/70FovFix.vpk";
        # Earlier names in custom/ take priority, so the alts have to sort
        # before the main VPK, which also has the classic versions
        heavy-animations-alt-fists.source =
          "${heavyAnimations}/70+ FOV/Heavy FP Animation Overhaul V3.1 - Alt Fist Animations.vpk";
        heavy-animations-alt-minigun.source =
          "${heavyAnimations}/70+ FOV/Heavy FP Animation Overhaul V3.1 - Alt Minigun Animations.vpk";
        heavy-animations-main.source =
          "${heavyAnimations}/70+ FOV/Heavy FP Animation Overhaul V3.11.vpk";
        scout-animations.source = "${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/387155";
          extension = "zip";
          hash = "sha256-KZYMhDKkoAyStcKIRaLfegOS8ISFNIow2NCHEgUmhbI=";
          stripRoot = false;
        }}/ScoutOverhaulV3/Scout FP Overhaul - 70+ FOV.vpk";
        spy-animations.source = "${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/210154";
          extension = "rar";
          nativeBuildInputs = [ pkgs.unar ];
          hash = "sha256-NISWFsi4cxxrl+F/Q65PmQWBsmSVnmokBiYAvidlceo=";
          stripRoot = false;
        }}/download/00A - Spy Overhaul - Alt Revolver Draw.vpk";
        soldier-animations.source = "${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/206752";
          extension = "rar";
          nativeBuildInputs = [ pkgs.unar ];
          hash = "sha256-0QEkYZIF3At5vA+MDtnfi6AfYYJqVgOjZsZaSO4tUTU=";
          stripRoot = false;
        }}/download/Soldier FP Anims Remade V.1.5.0 - 70 FOV.vpk";
        demoman-animations.source = "${pkgs.fetchzip {
          url = "https://gamebanana.com/dl/387943";
          extension = "zip";
          hash = "sha256-TW3MzM/v6Vog2NG+9de9xvrogpLcVQzS7x7PeInfhXY=";
          stripRoot = false;
        }}/Demo FP Anims - Far.vpk";
      };

      particleMods.toon-explosions.source = "${pkgs.fetchzip {
        url = "https://gamebanana.com/dl/39707";
        extension = "rar";
        nativeBuildInputs = [ pkgs.unar ];
        hash = "sha256-yrnpQ6KzMNheem2bkWlSgLA7vaomULRGt4BTwBS6CRQ=";
        stripRoot = false;
      }}/download/toon_explosions_v1.1.vpk";
      # Keeps the Dragon's Fury effects, see non_nix/tf2/reduced-flames.py
      particleMods.reduced-flames.source = "${pkgs.runCommand "reduced-flames" { } ''
        ${config.programs.tf2-preload.python}/bin/python3 ${../non_nix/tf2/reduced-flames.py} \
          ${config.programs.tf2-preload.casualPreLoader} \
          ${pkgs.fetchzip {
            url = "https://gamebanana.com/dl/1027935";
            extension = "rar";
            nativeBuildInputs = [ pkgs.unar ];
            hash = "sha256-5nyZEQPFdn8RIuUxbQ1eeQoLho+BJyTijRvXVD3puYM=";
            stripRoot = false;
          }}/nofire "$out"
      ''}";
      # Rocket, stickybomb and grenade explosions
      particles.explosion = "toon-explosions";
      particles.flamethrower = "reduced-flames";
    };

    # Not preloaded, see noHats above
    home.file."${config.programs.mastercomfig.tfDir}/custom/no_hats_bgum.vpk".source =
      "${noHats}/no_hats_bgum_master/no_hats_bgum.vpk";
  };
}
