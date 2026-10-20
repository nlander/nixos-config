{ config, pkgs, lib, inputs, systemParameters, ... }:

{
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "elodie";
  home.homeDirectory = "/home/elodie";

  imports = [
    ./config/firefox.nix
    ./config/fish.nix
    ./config/git.nix
    ./config/kitty.nix
    ./config/tmux.nix
    ./config/obs.nix
  ] ++ lib.optional (systemParameters.windowManager == "hyprland") ./config/hyprland/hyprland.nix
    ++ lib.optional (systemParameters.windowManager == "gnome") ./config/gnome.nix;

  home.pointerCursor = {
    name = "Breeze_Hacked";
    package = pkgs.breeze-hacked-cursor-theme;
    size = 32;
    gtk.enable = true;
    hyprcursor.enable = systemParameters.windowManager == "hyprland";
  };

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "24.11"; # Please read the comment before changing.

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = with pkgs; [
    simple-scan
    xsane
    img2pdf
    wl-clipboard
    evtest
    gimp
    unzip
    zoom-us
    google-chrome
    (cozy.overrideAttrs (oldAttrs : {
      src = inputs.cozy;
      nativeBuildInputs = (oldAttrs.nativeBuildInputs or []) ++ [
        python3Packages.inject
        blueprint-compiler
      ];
      propagatedBuildInputs = (oldAttrs.propagatedBuildInputs or []) ++ [
        python3Packages.inject
        python3Packages.pillow
      ];
    }))
    inputs.tmux-paste.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.debug-files.packages.${pkgs.stdenv.hostPlatform.system}.default
    # # Adds the 'hello' command to your environment. It prints a friendly
    # # "Hello, world!" when run.
    # pkgs.hello

    # # It is sometimes useful to fine-tune packages, for example, by applying
    # # overrides. You can do that directly here, just don't forget the
    # # parentheses. Maybe you want to install Nerd Fonts with a limited number of
    # # fonts?
    # (pkgs.nerdfonts.override { fonts = [ "FantasqueSansMono" ]; })

    # # You can also create simple shell scripts directly inside your
    # # configuration. For example, this adds a command 'my-hello' to your
    # # environment:
    # (pkgs.writeShellScriptBin "my-hello" ''
    #   echo "Hello, ${config.home.username}!"
    # '')
  ];

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/elodie/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    EDITOR = "vim";
    MOZ_ENABLE_WAYLAND = "1";
    NIXOS_OZONE_WL = "1";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
