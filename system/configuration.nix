{
  pkgs,
  lib,
  ...
}:

# TODO: Make this file as hardware-agnostic as possible.
{
  # Note: Bootloader and filesystem configuration is now hardware-specific.

  hardware = {
    # Mainly for osu-lazer's built-in OTD to function properly
    opentabletdriver.enable = true;

    enableRedistributableFirmware = true;
    graphics.enable = true;
    bluetooth.enable = true;
  };

  nixpkgs.config.allowUnfree = true;

  nix = {
    channel.enable = false;
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];

      # The default of 16 is a bit much.
      max-substitution-jobs = 8;

      # Some "build jobs" are actually curl downloads...
      # Same problem as max-substition-jobs being too high.
      max-jobs = 8;
    };
  };

  users.users.t = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "corectrl"
    ];
  };

  security = {
    polkit.enable = true;
    rtkit.enable = true;

    pam.services = {
      swaylock.text = "auth include login";

      # On user login, unlock GNOME Keyring with the same password used to login.
      # This will create a keyring called "Login" which is different from "Default Keyring".
      # So make sure to have this enabled before letting apps populate the keyring.
      login.enableGnomeKeyring = true;
    };
  };

  environment.systemPackages = with pkgs; [
    neovim
    git
    man-pages
    file
    ntfs3g
  ];

  networking.networkmanager.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };

  programs = {
    nh = {
      enable = true;
      clean.enable = true;
      clean.extraArgs = "--keep-since 4d --keep 3";
    };

    dconf.enable = true;
    corectrl.enable = true;

    bash = {
      shellAliases = {
        ls = "ls --color=auto";
        ll = "ls -lh";
        la = "ll -a";
        ip = "ip -c";
        du = "du -xhad1";
      };

      promptInit = builtins.readFile ./prompt-init.sh;
    };

    htop = {
      enable = true;
      settings = {
        hide_userland_threads = 1;
        show_program_path = 0;
        highlight_changes = 1;
        highlight_changes_delay_secs = 1;
        delay = 10;
        tree_view = 1;
      };
    };

    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };
}
