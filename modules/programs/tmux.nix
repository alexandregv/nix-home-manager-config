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
in
{
  home.packages = [ tmuxresume ];

  programs.tmux = {
    enable = true;

    plugins = [
      pkgs.tmuxPlugins.fingers
    ];

    extraConfig = builtins.readFile ../../dotfiles/.config/tmux/tmux.conf + ''

      # tmuxresume: watcher records sessions as they change (config: ~/.config/tmuxresume/config.toml)
      run-shell -b '${lib.getExe tmuxresume} watch'
    '';
  };

  xdg.configFile."tmuxresume/config.toml".source = ../../dotfiles/.config/tmuxresume/config.toml;
}
