{ config, pkgs, ... }:

{
  # TODO: Figure out how to make these programs "opt-in"

  home.packages = with pkgs; [
    fastfetch
    dex
    brightnessctl
    grim
    slurp
    wl-clipboard
    pavucontrol
    nvtop
    xdg-utils
    jq
    nemo
    nemo-fileroller
    p7zip
    dua
    osu-lazer-bin
  ];

  programs.thunderbird = {
    enable = true;
    profiles.myprofile = {
      isDefault = true;
    };
  };

  # TODO: This should probably be moved elsewhere
  accounts.email.accounts."t@trustytrojan.dev" = {
    primary = true;
    address = "t@trustytrojan.dev";
    userName = "t";
    realName = "t";

    thunderbird.enable = true;

    imap = {
      host = "mx.trustytrojan.dev";
      port = 993;
      tls.enable = true;
    };
    smtp = {
      host = "mx.trustytrojan.dev";
      port = 465;
      tls.enable = true;
    };
  };

  programs.prismlauncher = {
    enable = false;
    package =
      with pkgs;
      (prismlauncher.override {
        jdks = [
          openjdk8 # For Forge 1.12.2
          openjdk25 # For Cleanroom
        ];
      });
  };

  # should move this to a "desktop-environment.nix" or sway-related file or something
  programs.wofi.enable = true;

  programs.vscode = {
    enable = true;
    package = pkgs.vscode-fhs;
    argvSettings = {
      password-store = "gnome-libsecret";
      enable-crash-reporter = false;
    };
  };

  programs.yt-dlp = {
    enable = false;
    settings = {
      embed-thumbnail = true;
      embed-metadata = true;
      remote-components = "ejs:github";
    };
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/html" = "librewolf.desktop";
      "x-scheme-handler/http" = "librewolf.desktop";
      "x-scheme-handler/https" = "librewolf.desktop";
      "x-scheme-handler/about" = "librewolf.desktop";
      "x-scheme-handler/unknown" = "librewolf.desktop";
      "inode/directory" = "nemo.desktop";
      "x-scheme-handler/file" = "nemo.desktop";
    };
  };

  # TODO: Move Vesktop theme CSS files to this repo
  xdg.configFile."vesktop/themes/tt-cv.css" = {
    source = pkgs.fetchurl {
      url = "https://github.com/trustytrojan/dotfiles/raw/refs/heads/main/.config/vesktop/themes/tt-cv.css";
      # Use `nix store prefetch-file <url>` to get the hash to paste below
      hash = "sha256-3YRBpSdFr63SF4oB1/JSDUOa3UMBEoUChvxzFiug4hg=";
    };
  };

  programs.vesktop = {
    enable = true;
    settings = {
      hardwareAcceleration = true;
      hardwareVideoAcceleration = true;
      hardwareVideoEncoding = true;
    };
  };

  # The easiest way to add command line flags to an Electron app: ~/.config/<app_name>-flags.conf
  # TODO: I have no idea if this is actually doing anything
  xdg.configFile."vesktop-flags.conf" = {
    text = ''
      password-store=gnome-libsecret
    '';
  };

  programs.librewolf = {
    enable = true;
    # The raw 'settings' object doesn't work. You have to wrap it inside a profile.
    profiles.default = {
      # This gets thrown in `user.js`, which runs **after** `prefs.js`.
      # `prefs.js` contains and is in sync with everything shown in `about:config`.
      settings = {
        "privacy.resistFingerprinting" = false;
        "identity.fxaccounts.enabled" = true;
        "media.autoplay.blocking_policy" = 2;
        # Consider uncommenting to save the layout set in the "Customize Toolbar..." menu
        # "browser.uiCustomization.state" = builtins.readFile ../firefox-prefs-browser.uiCustomization.state.json;
      };
    };
  };

  programs.mpv = {
    enable = true;
    config = {
      hwdec = "auto-safe";
    };
  };

  programs.foot = {
    enable = true;
    settings = {
      main.font = "Iosevka:size=12";

      colors-dark = {
        alpha = 0.25;
        cursor = "002b36 93a1a1";
        background = "202020";
        foreground = "a3b4b6";

        regular0 = "073642";
        regular1 = "dc322f";
        regular2 = "859900";
        regular3 = "b58900";
        regular4 = "268bd2";
        regular5 = "d33682";
        regular6 = "2aa198";
        regular7 = "eee8d5";

        bright0 = "08404f";
        bright1 = "e35f5c";
        bright2 = "9fb700";
        bright3 = "d9a400";
        bright4 = "4ba1de";
        bright5 = "dc619d";
        bright6 = "32c1b6";
        bright7 = "ffffff";
      };
    };
  };
}
