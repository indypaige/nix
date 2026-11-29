{ pkgs, env, ... }@inputs: let f = { enable = true; };
                               i = x: (import x inputs) // f;
in {
  programs.home-manager.enable                 = true;

  home.stateVersion                            = "26.05";

  home.homeDirectory                           = "/home/" + env.user;
  home.username                                = env.user;

  home.pointerCursor                           = i ./home/cursor.nix;

  home.shell                                   = {
    enableZshIntegration = true;
  };

  imports                                      = [
    env.inputs.catppuccin.homeModules.catppuccin
  ];

  catppuccin                                   = {
    accent     = "lavender";
    flavor     = "frappe";

    autoEnable = true;

    enable     = true;

    hyprland   = {
      enable = false;
    };
  };

  home.packages                                = with pkgs; [
    nerd-fonts.iosevka
    prismlauncher
    pavucontrol
    lsp-plugins
    alsa-utils
    overskride
    iosevka
    ripgrep
    zrythm
    ledger
    lutris
    godot
    nmgui
    unzip
    slurp
    nemo
    grim
    vlc
    feh
  ];

  xsession                                     = {
    enable = true;

    windowManager.xmonad = i ./wm/xmonad/xmonad.nix;
  };

  gtk                                          = i ./home/gtk.nix;

  services                                     = {
    mpdscribble     = i ./services/mpdscribble.nix;
    blanket         = i ./services/blanket.nix;
    dunst           = i ./services/dunst.nix;
    emacs           = i ./services/emacs.nix;
    mpd             = i ./services/mpd.nix;
  };

  programs                                     = {
    thunderbird = i ./programs/thunderbird.nix;
    chromium    = i ./programs/chromium.nix;
    starship    = i ./programs/starship.nix;
    vesktop     = i ./programs/vesktop.nix;
    wezterm     = i ./programs/wezterm/wezterm.nix;
    xmobar      = i ./programs/xmobar/xmobar.nix;
    direnv      = i ./programs/direnv.nix;
    emacs       = i ./programs/emacs/emacs.nix;
    rofi        = i ./programs/rofi.nix;
    eza         = i ./programs/eza.nix;
    ssh         = i ./programs/ssh.nix;
    git         = i ./programs/git.nix;
    zsh         = i ./programs/zsh.nix;
  };

  home.file."side-update.sh"                   = {
    enable     = true;
    executable = true;

    text       = ''
    #!/bin/sh
    nix flake update nix --flake /etc/nixos
    nixos-rebuild switch
    '';
  };

  home.file."full-update.sh"                   = {
    enable     = true;

    executable = true;

    text       = ''
    #!/bin/sh
    nix flake update --flake /etc/nixos
    nixos-rebuild switch
    '';
  };

  xdg.configFile."shell"                       = {
    source = pkgs.lib.getExe pkgs.zsh;
  };
}
