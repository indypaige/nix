{ ... }:

let extraConfig = builtins.readFile ./init.el;
in {
  inherit extraConfig;

  extraPackages = epkgs: with epkgs; [
    rainbow-identifiers
    gruber-darker-theme
    rainbow-delimiters
    multiple-cursors
    org-super-agenda
    catppuccin-theme
    org-auto-tangle
    impatient-mode
    org-superstar
    gdscript-mode
    haskell-mode
    racket-mode
    org-contrib
    ledger-mode
    kotlin-mode
    idris2-mode
    inheritenv
    swift-mode
    pdf-tools
    yaml-mode
    rust-mode
    org-recur
    qml-mode
    poly-org
    lua-mode
    nix-mode
    ligature
    polymode
    org-roam
    tuareg
    elcord
    quack
    envrc
    magit
    dash
    smex
  ];
}
