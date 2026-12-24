# Home-Manager (Nix) config and dotfiles

Find the raw dotfiles in [`./dotfiles/`](./dotfiles/).  
I usually prefer the raw config, i.e I use `programs.tmux` to handle the tmux plugins with home-manager, but the config is still a raw tmux.conf.  
Use `make build` to build the full flat files.

### Usage

1. Setup standalone nix
2. Clone the repo in `~/.config/home-manager`
3. First time only, to get `make` and [nh](https://github.com/nix-community/nh): `nix --extra-experimental-features "nix-command flakes" develop -c make switch`
4. Then, run `make build` or `make switch` (AKA `nh home build .` and `nh home switch .`). `make update` also updates the flake inputs

Prefer plain Home Manager? `home-manager switch --flake . -b backup` works too.

### Neovim

The nvim config lives in [`./dotfiles/.config/nvim`](./dotfiles/.config/nvim/) and has its own README, including how to use it without Nix.  
Unlike the other dotfiles, `~/.config/nvim` is a live symlink to this repo: edits apply without `make switch`. Plugins are managed by `vim.pack`, not Nix.
