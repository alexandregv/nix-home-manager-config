{
  description = "Home Manager configuration of Reach";

  inputs = {
    nixpkgs.url  = "github:nixos/nixpkgs/nixos-26.11";
    unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager-src = {
      url = "github:nix-community/home-manager/release-26.11";
      flake = true;
    };

    hister.url = "github:asciimoo/hister";
    bluebuild.url = "https://flakehub.com/f/blue-build/cli/v0.9.36.tar.gz";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
    nixpkgs-multiverse.url = "github:fzakaria/nixpkgs-multiverse";

    # neovim 0.13.0 via NixOS/nixpkgs#599971; drop once it reaches unstable
    nixpkgs-neovim.url = "github:MishowHD/nixpkgs/653484a3d796a821f8462a3a1d415ac89183c52c";
  };

  outputs =
    { nixpkgs, nixpkgs-multiverse, unstable, home-manager-src, hister, bluebuild, nix-flatpak, nixpkgs-neovim, ... }:
    let
      system = "x86_64-linux";

      neovimPkgs = import nixpkgs-neovim { inherit system; };

      pkgs = import nixpkgs {
        inherit system;
        # config.allowUnfree = true;
        overlays = [
          (final: prev: {
            bluebuild = bluebuild.packages.${prev.stdenvNoCC.hostPlatform.system}.default;
            mvs = nixpkgs-multiverse.packages.${prev.stdenvNoCC.hostPlatform.system}.mvs;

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
        overlays = [
          (final: prev: { neovim = neovimPkgs.neovim; })
        ];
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
          hister.homeModules.default
          nix-flatpak.homeManagerModules.nix-flatpak
        ];
      };
    in
    {
      homeConfigurations."reach" = homeConfiguration;
      packages.${system}.default = homeConfiguration.activationPackage;
    };
}
