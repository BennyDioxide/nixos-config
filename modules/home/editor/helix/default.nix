{
  flake,
  lib,
  pkgs,
  helixPlugins,
  ...
}:
let
  inherit (flake.inputs) helix-fcitx-focus;
  inherit (pkgs.stdenv.hostPlatform) system;
in
{
  imports = [
    flake.inputs.nhx.homeManagerModules.default
  ];

  xdg.mimeApps.associations.added."inode/directory" = [ "Helix.desktop" ];
  xdg.configFile."helix/helix.scm".source = ./helix.scm;

  programs.nhx = {
    enable = true;
    package = null;
    steel = {
      enable = true;
      lsp.enable = true;
      extra = builtins.readFile ./init.scm;
    };

    plugins = {
      forest.enable = true;

      oil.enable = true;

      previously = {
        enable = true;
        requirePath = "previously.hx/previously.scm";
      };

      show-keys = {
        enable = true;
        requirePath = "showkeys/showkeys.scm";
      };

      fake-warp = {
        enable = true;
        extra = "(install-fake-warp!)";
      };

      moka = {
        enable = true;
        config = {
          sections = [
            {
              align = "left";
              segments = [
                { kind = "mode"; }
                { kind = "file"; }
              ];
            }
            {
              align = "right";
              segments = [
                { kind = "lsp"; }
                { kind = "git-branch"; }
                { kind = "position"; }
              ];
            }
          ];
          bufferline.enable = false;
        };
      };

      trail.enable = true;

      scooter.enable = true;
      scooter.package = helixPlugins.scooter.overrideAttrs {
        nativeBuildInputs = [ pkgs.pkgconf ];
        buildInputs = [ pkgs.oniguruma ];
      };

      steel-pty = {
        enable = true;
        requirePath = "steel-pty/term.scm";
        extra = ''(set-default-shell! "nu")'';
      };

      paredit = {
        enable = true;
        requirePath = "paredit.hx/paredit.scm";
      };

      splash-hx = {
        enable = true;
        requirePath = "splash-hx/splash.scm";
      };
    }
    // lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
      helix-fcitx-focus =
        let
          fcitx-focus = helix-fcitx-focus.packages.${system}.default;
        in
        {
          enable = true;
          package = fcitx-focus // {
            cogName = "helix-fcitx-focus";
            native = "${fcitx-focus}/lib";
          };
          requirePath = "helix-fcitx-focus/share/steel/cogs/helix-fcitx-focus/cogs/fcitx-focus.scm";
        };

      helix-discord-rpc = {
        enable = true;
        package = helixPlugins.buildHelixPluginWithNative {
          pname = "helix-discord-rpc";
          version = "0.1.0";
          src = pkgs.fetchFromGitHub {
            owner = "norinorin";
            repo = "helix-discord-rpc";
            rev = "5b5f134c30c3a3d9a6f3565e8cc56973230bc7ef";
            hash = "sha256-L+fExKl4X1BHi+BIKHgBPtqyHHjqAc0qwyvCq8c0B0E=";
          };
          cargoHash = "sha256-YnAQ1NFP3hEV/nNK/L8TGpOgqXTU/40WpFbFd5kHizA=";
        };
      };
    };
  };

  programs.helix = {
    enable = true;
    package = pkgs.steelix;
    defaultEditor = true;
    extraPackages = with pkgs; [
      clang-tools
      lldb
      ty
      steel
      fennel-ls
      fnlfmt
      nixd
      clojure-lsp
      cljfmt
    ];
    settings = {
      theme = "fleet_dark";
      editor = {
        true-color = true;
        cursorline = true;
        line-number = "relative";
        rulers = [ 80 ];
        shell = [
          "nu"
          "-c"
        ];
        bufferline = "always";

        cursor-shape = {
          normal = "block";
          insert = "bar";
          select = "block";
        };
      };

      keys.normal = {
        n = "move_visual_line_down";
        e = "move_visual_line_up";
        i = "move_char_right";
        s = "insert_mode";
        G = "select_regex";
        l = "extend_line_below";
        space.x.s = ":write";
        space.x.c = ":quit";
        "[".l = "goto_line_start";
        "]".l = "goto_line_end";
        minus.f = "find_prev_char";
      };
    };
    languages.language = [
      {
        name = "nix";
        auto-format = true;
        formatter.command = lib.getExe pkgs.nixfmt;
      }
      {
        name = "markdown";
        scope = "source.markdown";
        file-types = [
          "md"
          "markdown"
        ];
        language-servers = [ "rime-ls" ];
      }
    ];
    languages.language-server = {
      texlab = {
        build.executable = "tectonic";
        build.args = [
          "-X"
          "compile"
          "%f"
          "--synctex"
          "--keep-logs"
          "--keep-intermediates"
          "--outdir=build"
          "-Zshell-excape"
        ];
        build.onSave = true;
        build.auxDirectory = "build";
        build.logDirectory = "build";
        build.pdfDirectory = "build";
        build.forwardSearchAfter = true;

        chktex.onOpenAndSave = true;
        chktex.onEdit = true;

        forwardSearch.executable = "zathura";
        args = [
          "--synctex-forward"
          "%l:%c:%f"
          "%p"
        ];
      };
    };
  };
}
