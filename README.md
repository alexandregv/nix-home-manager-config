# Home-Manager (Nix) config and dotfiles

Find the raw dotfiles in [`./dotfiles/`](./dotfiles/).  
I usually prefer the raw config, i.e I use `programs.tmux` to handle the tmux plugins with home-manager, but the config is still a raw tmux.conf.  
Use `make build` to build the full flat files.

### Usage

1. Setup standalone nix and home-manager
2. Clone the repo in `~/.config/home-manager`
3. Run `make build` or `make switch` (AKA `home-manager build --flake .` and `home-manager switch --flake .`)

### Neovim

The nvim config lives in [`./dotfiles/.config/nvim`](./dotfiles/.config/nvim/) and has its own README, including how to use it without Nix. With Nix, plugins are listed in [`nvim.nix`](./modules/programs/nvim.nix).  
To try Lua edits without `make switch`: `XDG_CONFIG_HOME=~/.config/home-manager/dotfiles/.config nvim`
