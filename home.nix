{ config, pkgs, unstablePkgs, ... }:

{
  home.username = "reach";
  home.homeDirectory = "/var/home/reach";

  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.05";

  home.keyboard = {
    layout = "us";
    variant = "altgr-intl";
  };

  # Manage versioned packages through nixpkgs-multiverse and its lockfile
  multiverse = {
    enable = true;
    lock = ./multiverse.lock;
  };

  # Other non-versioned packages
  home.packages = [
    unstablePkgs.neovim
    pkgs.bat
    pkgs.bluebuild
    pkgs.delta
    pkgs.devenv
    pkgs.dive
    pkgs.extract_url
    pkgs.fx
    pkgs.gcc
    pkgs.gdb
    pkgs.gnumake
    pkgs.herdr
    pkgs.hl-log-viewer
    pkgs.k3d
    pkgs.kafkactl
    pkgs.keycloak
    pkgs.mddog
    pkgs.meteor-git
    pkgs.mpv
    pkgs.mvs
    pkgs.ncdu
    pkgs.nixd
    pkgs.nixfmt
    pkgs.nwg-displays
    pkgs.pgcli
    pkgs.sq
    pkgs.tree-sitter
    pkgs.xan
  ];

  home.file = {
    ".inputrc".source = dotfiles/.inputrc;
    #".bashrc".source = dotfiles/.bashrc;
    ".local/bin/vpn-fzf".source = dotfiles/.local/bin/vpn-fzf;
    ".urlview".source = dotfiles/.urlview;
    ".gitconfig".source = dotfiles/.gitconfig;
  };

  xdg.configFile = {
    "nix/nix.conf".source = dotfiles/.config/nix/nix.conf;
    "tmux/tokyonight_storm.tmux".source = dotfiles/.config/tmux/tokyonight_storm.tmux;
    "ghostty/config".source = dotfiles/.config/ghostty/config;
    "ghostty/themes/tokyonight-storm".source = dotfiles/.config/ghostty/themes/tokyonight-storm;
    "nogon/config.yaml".source = dotfiles/.config/nogon/config.yaml;
    "gdb/gdbearlyinit".source = dotfiles/.config/gdb/gdbearlyinit;
    "gdb/gdbinit".source = dotfiles/.config/gdb/gdbinit;
    "k3d/basic-cluster.yaml".source = dotfiles/.config/k3d/basic-cluster.yaml;
    "bat/config".source = dotfiles/.config/bat/config;
    "herdr/config.toml".source = dotfiles/.config/herdr/config.toml;
    "hypr/hyprland.lua".source = dotfiles/.config/hypr/hyprland.lua;
    "hypr/monitors.lua".source = dotfiles/.config/hypr/monitors.lua;
    "hypr/workspaces.lua".source = dotfiles/.config/hypr/workspaces.lua;
    # Live symlink, so vim.pack can write its lockfile
    "nvim".source = config.lib.file.mkOutOfStoreSymlink "${config.xdg.configHome}/home-manager/dotfiles/.config/nvim";
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  home.sessionVariables = {
    EDITOR = "nvim";
    FIGNORE = ":.lock:.sum";

    DOCKER_HOST = "unix://$XDG_RUNTIME_DIR/podman/podman.sock";
    DOCKER_SOCK = "$XDG_RUNTIME_DIR/podman/podman.sock";
  };

  home.sessionPath = [
    "$HOME/.local/bin"
    "$HOME/.local/bin/gobin"
  ];

  disabledModules = [
    "programs/tmux.nix"
  ];

  imports = [
    ./modules/services/nogon.nix
    ./modules/services/flatpak.nix

    ./modules/programs/atuin.nix
    ./modules/programs/fzf-git.nix
    ./modules/programs/overrides/tmux.nix
    ./modules/programs/tmux.nix
    ./modules/programs/ssh.nix
    ./modules/programs/opencode.nix
  ];

  programs = {
    home-manager.enable = true; # Let Home Manager install and manage itself.
    nh = {
      enable = true;
      homeFlake = "${config.xdg.configHome}/home-manager";
      clean = {
        enable = true;
        extraArgs = [ "--keep" "5" "--keep-since" "14d" ];
      };
    };
    bash = {
      enable = true;
      bashrcExtra = builtins.readFile ./dotfiles/.bashrc;
    };
    direnv = {
      enable = true;
      enableBashIntegration = true;
      nix-direnv.enable = true;
    };
  };
}
