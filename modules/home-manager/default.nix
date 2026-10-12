{
  config,
  pkgs,
  lib,
  homeDirectory,
  inputs,
  ...
}: let
  inherit (inputs.nix-index-database.homeModules) nix-index;
  GOPATH = "${config.home.homeDirectory}/go";
  GOBIN = "${GOPATH}/bin";
in {
  manual.manpages.enable = true;

  home = {
    packages = with pkgs; [
      # ansible # An ansible test is failing during the build
      _1password-cli
      alejandra
      biome
      cachix
      carapace-bridge
      clang
      corepack
      curl
      deadnix
      delta
      dust
      emscripten
      fd
      figlet
      fontconfig
      fx
      fzf
      git
      glib
      go
      gojq
      gopls
      graphviz
      hurl
      imagemagick
      inetutils
      jaq
      jd-diff-patch
      jq
      libcxx
      llvm
      lua
      lua52Packages.luacheck
      lxs-nvim
      manix
      multimarkdown
      nushell
      nerd-fonts.commit-mono
      nerd-fonts.jetbrains-mono
      nerd-fonts.recursive-mono
      nghttp2
      nix-prefetch-git
      mcp-nixos
      # inputs.mq.packages.${pkgs.stdenv.hostPlatform.system}.mq
      nil
      nixd
      pandoc
      pcre
      pinentry-tty
      pkg-config
      repomix
      ripgrep
      rustup
      scc
      shellcheck
      statix
      tokei
      typescript
      uutils-coreutils-noprefix
      volta
      xh
      zed-editor
    ];

    inherit homeDirectory;

    stateVersion = "26.05";

    shellAliases = {
      jq = "jaq";
    };

    sessionPath = [
      "$VOLTA_HOME/bin"
      "${config.home.homeDirectory}/${GOBIN}"
      "${config.home.homeDirectory}/.local/bin"
    ];

    sessionVariables = {
      EDITOR = "nvim";
      HISTTIMEFORMAT = "%F %T ";
      MANPAGER = "nvim +Man!";
      VOLTA_FEATURE_PNPM = 1;
      VOLTA_HOME = "${config.home.homeDirectory}/.local/share/volta";
    };
  };

  xdg.enable = true;

  imports = [
    nix-index
    ./alacritty
    ./fish
    ./ghostty
    ./git
    ./herdr
    ./nushell
    ./starship
    ./tmux
    ./zed
  ];

  programs = {
    home-manager = {
      enable = true;
    };

    bash.enable = true;

    # tmux disabled in favor of herdr
    tmux.enable = lib.mkForce false;

    bat = {
      enable = true;
      config = {
        italic-text = "always";
        pager = "less --RAW-CONTROL-CHARS --quit-if-one-screen --mouse";
        map-syntax = [".ignore:Git Ignore"];
      };
    };

    bottom.enable = true;

    broot = {
      enable = true;
      enableFishIntegration = true;
      enableNushellIntegration = true;
    };

    carapace = {
      enable = true;
      enableBashIntegration = true;
      enableFishIntegration = true;
      enableNushellIntegration = true;
      enableZshIntegration = true;
    };

    command-not-found = {
      enable = false;
    };

    difftastic = {
      enable = true;
      git = {
        mode = "difftool";
      };
    };

    eza = {
      enable = true;
      enableFishIntegration = true;
      enableNushellIntegration = true;
      extraOptions = [
        "--group-directories-first"
        "--header"
      ];
      git = true;
      icons = "auto";
    };

    fzf = {
      enable = true;
      enableFishIntegration = true;
      enableNushellIntegration = false;
    };

    gh = {
      enable = true;
      gitCredentialHelper = {
        enable = true;
      };
      settings = {
        git_protocol = "ssh";
        prompt = "enabled";
        editor = "${pkgs.vim}/bin/vim";
        pager = "${pkgs.delta}/bin/delta";
        version = 1;
      };
    };

    go = {
      enable = true;
      env = {inherit GOBIN GOPATH;};
    };

    ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings = {
        "*" = {
          AddKeysToAgent = lib.mkDefault "no";
          Compression = lib.mkDefault false;
          ControlMaster = lib.mkDefault "no";
          ControlPath = lib.mkDefault "~/.ssh/master-%r@%n:%p";
          ControlPersist = lib.mkDefault "no";
          ForwardAgent = lib.mkDefault false;
          HashKnownHosts = lib.mkDefault false;
          ServerAliveCountMax = lib.mkDefault 3;
          ServerAliveInterval = lib.mkDefault 0;
          UserKnownHostsFile = lib.mkDefault "~/.ssh/known_hosts";
        };
      };
    };

    gpg = {
      enable = true;
      settings = {
        auto-key-locate = "local";
        pinentry-mode = "loopback";
        utf8-strings = true;
      };
    };

    helix = {
      enable = true;
      settings = {
        editor = {
          cursor-shape = {
            normal = "block";
            insert = "bar";
            select = "underline";
          };
          lsp.display-messages = true;
        };
        keys.normal = {
          space.space = "file_picker";
        };
      };
      languages = {
        language = [
          {
            name = "nix";
            file-types = ["nix"];
            comment-token = "#";
            auto-format = true;
            language-servers = {
              command = "${pkgs.nixd}/bin/nixd";
            };
          }
        ];
      };
    };

    nix-index = {
      enable = true;
      enableFishIntegration = true;
    };

    nix-index-database = {
      comma.enable = true;
    };

    direnv = {
      enable = true;
      nix-direnv = {
        enable = true;
      };
    };

    ripgrep.enable = true;

    tealdeer.enable = true;

    zoxide = {
      enable = true;
      enableFishIntegration = true;
      enableNushellIntegration = true;
    };
  };

  stylix = {
    targets = {
      alacritty = {
        enable = false;
      };
      neovim = {
        enable = false;
      };
    };
  };

  /*
   services = {
  gpg-agent = {
    enable = true;
    defaultCacheTtl = 86400;
    defaultCacheTtlSsh = 86400;
    enableBashIntegration = true;
    enableFishIntegration = true;
    enableSshSupport = true;
    enableExtraSocket = true;
    extraConfig = ''
      allow-emacs-pinentry
      allow-loopback-pinentry
    '';
    grabKeyboardAndMouse = true;
    pinentryPackage = pkgs.pinentry-tty;
  };
  };
  */
}
