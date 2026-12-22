{ pkgs, lib, ... }:
let
  # Session save/restore (https://github.com/Dev-Bilaspure/tmuxresume), not in nixpkgs
  tmuxresume = pkgs.buildGoModule rec {
    pname = "tmuxresume";
    version = "0.2.3";
    src = pkgs.fetchFromGitHub {
      owner = "Dev-Bilaspure";
      repo = "tmuxresume";
      rev = "0fb22818deebc1e0e36f01f5dacef11c25fa4137";
      hash = "sha256-1W9rxNOpotT5W8Kdqmtv0jh0qgHtxAIMftbv2dSNrA0=";
    };
    vendorHash = "sha256-b4LtPtVGBfMTHeTpMlm5rpt5X9bSAKruuuXA/52oqTE=";
    subPackages = [ "cmd/tmuxresume" ];
    ldflags = [ "-s" "-w" "-X main.version=${version}" ];
    doCheck = false; # tests drive a real tmux server
    meta.mainProgram = "tmuxresume";
  };

  vpnStatus = pkgs.tmuxPlugins.tmux-vpn-status.rtp;

  vpnFzf = pkgs.writeShellApplication {
    name = "vpn-fzf";
    runtimeInputs = with pkgs; [ fzf gawk gnugrep ];
    bashOptions = [ ];
    text = builtins.readFile ../../dotfiles/.local/bin/vpn-fzf;
  };
in
{
  home.packages = [ tmuxresume ];

  programs.tmux = {
    enable = true;

    plugins = [
      pkgs.tmuxPlugins.fingers
      {
        plugin = pkgs.tmuxPlugins.tmux-vpn-status;
        extraConfig = ''
          set -g @vpn-status-symbol-color '#e0af68'
          set -g @vpn-status-text-color '#737aa2'
          # Used in status-right (see tokyonight_storm.tmux), boxed like the other segments, hidden when no VPN is active
          set -g @vpn-status "#{?#{!=:#(${vpnStatus}),},#[fg=#737aa2 bg=#292e42]  #(${vpnStatus})  #[default] ,}"
        '';
      }
    ];

    extraConfig = builtins.readFile ../../dotfiles/.config/tmux/tmux.conf + ''

      # tmuxresume: watcher records sessions as they change (config: ~/.config/tmuxresume/config.toml)
      run-shell -b '${lib.getExe tmuxresume} watch'

      bind-key -N "Show VPN selection modal" V run-shell '${lib.getExe vpnFzf}'
    '';
  };

  xdg.configFile."tmuxresume/config.toml".source = ../../dotfiles/.config/tmuxresume/config.toml;
}
