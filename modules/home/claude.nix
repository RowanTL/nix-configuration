{ lib, config, pkgs, ... }:

let
  reaVersion = "7.1.0";
  reaSrc = pkgs.fetchzip {
    url = "https://registry.npmjs.org/rea-agents/-/rea-agents-${reaVersion}.tgz";
    hash = "sha256-UFdG0X+TRiABWitRXj8RbWOyyZTtTQ8IC/H4Uh2yKrk=";
    stripRoot = false;
  };
  mattpocockSkills = pkgs.fetchFromGitHub {
    owner = "mattpocock";
    repo = "skills";
    rev = "v1.3.2";
    hash = "sha256-ej0ATi0BWaAx+83dBwgCQxr9J2L2qEwKhUIeIRJ03Go=";
  };
  mattpocockCategories = [ "engineering" "productivity" ];
  mattpocockSkillSet = lib.foldl' (acc: category:
    acc // lib.mapAttrs
      (name: _: "${mattpocockSkills}/skills/${category}/${name}")
      (lib.filterAttrs (_: type: type == "directory")
        (builtins.readDir "${mattpocockSkills}/skills/${category}"))
  ) { } mattpocockCategories;
  reaMcp = pkgs.writeShellApplication {
    name = "rea-mcp";
    runtimeInputs = [ pkgs.nodejs ];
    text = ''exec npx -y rea-agents@${reaVersion} mcp'';
  };
  blenderMcp = pkgs.writeShellApplication {
    name = "blender-mcp";
    runtimeInputs = [ pkgs.uv pkgs.git ];
    text = ''exec uvx --from "git+https://projects.blender.org/lab/blender_mcp.git#subdirectory=mcp" blender-mcp'';
  };
in
{
  options = {
    home-claude.enable
      = lib.mkEnableOption "enable custom claude code";
  };

  config = lib.mkIf config.home-claude.enable {
    programs.claude-code = {
      enable = true;
      # moiraine-sedai is claude-code plus ripgrep, from modules/overlays
      package = pkgs.moiraine-sedai;

      mcpServers = {
        nixos.command = lib.getExe pkgs.mcp-nixos;
        rea.command = lib.getExe reaMcp;
        wordcraft = {
          command = "${pkgs.wordcraft}/bin/wordcraft-cli";
          args = [ "mcp" "--connect" "127.0.0.1:7981" ];
        };
        # file-based mode: the read/write roots are the only place it can touch disk
        wordcraft-files = {
          command = "${pkgs.wordcraft}/bin/wordcraft-cli";
          args = [
            "mcp"
            "--automation-read-root" "${config.home.homeDirectory}/Documents"
            "--automation-write-root" "${config.home.homeDirectory}/Documents/wordcraft"
          ];
        };
        # headless mode: file access only under the read/write roots
        photocraft = {
          command = "${pkgs.photocraft}/bin/photocraft-cli";
          args = [
            "mcp"
            "--automation-read-root" "${config.home.homeDirectory}/Documents"
            "--automation-write-root" "${config.home.homeDirectory}/Documents/photocraft"
          ];
        };
        # live mode: bridges to a running app started with
        # `photocraft --control 7982 --control-token-file ~/.config/photocraft/control-token`
        photocraft-live = {
          command = "${pkgs.photocraft}/bin/photocraft-cli";
          args = [
            "mcp"
            "--bridge" "127.0.0.1:7982"
            "--control-token-file" "${config.home.homeDirectory}/.config/photocraft/control-token"
          ];
        };
        godot.command = lib.getExe pkgs.godot-mcp;
        # needs the Blender Lab add-on running in Blender 5.1+ (enable Allow Online Access)
        blender.command = lib.getExe blenderMcp;
      };

      skills = mattpocockSkillSet // {
        reverse-engineer-anything = "${reaSrc}/package/skills/reverse-engineer-anything";
      };
    };

    home.file.".claude/CLAUDE.md".source = ../non_nix/claude/CLAUDE.md;
  };
}
