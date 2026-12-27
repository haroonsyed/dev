{ config, pkgs, inputs, ... }: 
let
  mv = inputs.multiverse.lib.mkMultiverse {
    system = pkgs.stdenv.hostPlatform.system;
    config.allowUnfree = true;
  };
in
{
  imports = [ inputs.hermes-agent.homeManagerModules.default ];

  home.username = "haroonsyed";
  home.homeDirectory = "/home/haroonsyed";
  home.stateVersion = "25.05";

  targets.genericLinux.enable = true; # Work on non-nixos
  
  programs.home-manager.enable = true;

  # Desktop client only. The remote gateway is the brain; no local
  # services.hermes-agent means no gateway service or autostart.
  programs.hermes-agent = {
    enable = true;
    desktop.enable = true;
  };
  home.packages = with pkgs; [
    # TODO: Separate out gaming and dev stuff
    # That way I could clone and use at work

    vscodium
    fzf
    zellij
    git
    tldr
    trash-cli
    btop
    kitty
    wl-clipboard
    cliphist
    fuzzel
    brightnessctl
    pamixer
    playerctl
    lazydocker
    opencode
    obsidian

    # Gaming
    protonup-ng
    discord
    (mv.version "moonlight-qt" "6.2.0")
    prismlauncher
    lutris

    # Neovim setup
    neovim

    # DE
    matugen
    wayle
    awww
    
    # General Applications
    google-chrome
    grimblast
    notepad-next
  ];

  home.pointerCursor = {
    gtk.enable = true;
    package = pkgs.kdePackages.breeze;
    name = "breeze_cursors";
    size = 24;
  };

  home.shellAliases = {
    code = "codium";
  };
}