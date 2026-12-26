{
  description = "Home Manager configuration of Reach";

  inputs = {
    nixpkgs.url  = "github:nixos/nixpkgs/nixos-26.11";
    unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager-src = {
      url = "github:nix-community/home-manager/release-26.11";
      flake = true;
    };

    nogon.url = "github:asciimoo/nogon";
    bluebuild.url = "https://flakehub.com/f/blue-build/cli/v0.9.36.tar.gz";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
    nixpkgs-multiverse.url = "github:fzakaria/nixpkgs-multiverse";

    tmux-vpn-status = {
      url = "github:alexandregv/tmux-vpn-status";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, nixpkgs-multiverse, unstable, home-manager-src, nogon, bluebuild, nix-flatpak, tmux-vpn-status, ... }:
    let
      system = "x86_64-linux";

      pkgs = import nixpkgs {
        inherit system;
        # config.allowUnfree = true;
        overlays = [
          (final: prev: {
            bluebuild = bluebuild.packages.${prev.stdenvNoCC.hostPlatform.system}.default;
            mvs = nixpkgs-multiverse.packages.${prev.stdenvNoCC.hostPlatform.system}.mvs;
            tmuxPlugins = prev.tmuxPlugins // {
              tmux-vpn-status = tmux-vpn-status.packages.${prev.stdenvNoCC.hostPlatform.system}.default;
            };

            # tmux master for OSC 7501, until 3.9 arrives
            tmux = prev.tmux.overrideAttrs (old: {
              version = "3.9-unstable-2026-12-24";
              src = final.fetchFromGitHub {
                owner = "tmux";
                repo = "tmux";
                rev = "0731f0dc0d71e412716c5e01c919610456bbb5b5";
                hash = "sha256-pPM4pzg+gKLu9cWT3aKBWf6hbgA9UanfnCk4Ub7FYA4=";
              };
              buildInputs = old.buildInputs ++ [ final.zlib ];
              configureFlags = map (f: if f == "--enable-sixel" then "--enable-images" else f) old.configureFlags;
              doInstallCheck = false;
            });

            # Fix bash-preexec to make direnv+atuin work (see https://github.com/nix-community/home-manager/issues/5958)
            bash-preexec = prev.bash-preexec.overrideAttrs {
              src = pkgs.fetchFromGitHub {
                owner = "rcaloras";
                repo = "bash-preexec";
                rev = "35fead9f3442bed7d096332c7845223f5dbf7faa";
                hash = "sha256-NcZxx7k2OkaeLtN2Iiu/fbstAIAA0QYRDEt37HAH/mg=";
              };
            };
          })
        ];
      };

      unstablePkgs = import unstable {
        inherit system;
        # config.allowUnfree = true;
      };

      # I don't like the "warning: 'install' is a deprecated alias for 'add'" warning
      patchedHomeManagerSrc = pkgs.runCommand "home-manager-patched" {} ''
        cp -R ${home-manager-src} $out
        chmod -R u+w $out
        substituteInPlace $out/modules/home-environment.nix \
          --replace-fail "profile install" "profile add"
      '';

      home-manager = import patchedHomeManagerSrc {
        inherit pkgs;
      };

      homeConfiguration = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;

        extraSpecialArgs = {
          inherit unstablePkgs;
        };

        modules = [
          ./home.nix
          nixpkgs-multiverse.homeManagerModules.default
          nogon.homeModules.default
          nix-flatpak.homeManagerModules.nix-flatpak
        ];
      };
    in
    {
      homeConfigurations."reach" = homeConfiguration;
      packages.${system}.default = homeConfiguration.activationPackage;
      formatter.${system} = pkgs.nixfmt;

      devShells.${system} = {
        default = pkgs.mkShell {
          packages = with pkgs; [
            gnumake
            nh
          ];
          NIX_CONFIG = "extra-experimental-features = nix-command flakes";
        };

        nvim = pkgs.mkShell {
          packages = with pkgs; [
            lua-language-server
            stylua
            tree-sitter
            tree-sitter-grammars.tree-sitter-lua
          ];
        };
      };
    };
}
