{ pkgs, ... }:
{
  programs.tmux = {
    enable = true;

    plugins = [
      pkgs.tmuxPlugins.resurrect
      pkgs.tmuxPlugins.fingers
    ];

    extraConfig = builtins.readFile ../../dotfiles/.config/tmux/tmux.conf;
  };
}
