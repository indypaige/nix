{ pkgs, ... }:

let extraConfig = builtins.readFile ./config.lua;
in {
  enableZshIntegration = true;

  inherit extraConfig;
}
