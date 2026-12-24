{ pkgs, ... }:
let
  inherit (pkgs) vimPlugins vimUtils fetchFromGitHub;

  # Not packaged in nixpkgs
  gopher-nvim = vimUtils.buildVimPlugin {
    pname = "gopher.nvim";
    version = "295e21e";
    src = fetchFromGitHub {
      owner = "olexsmir";
      repo = "gopher.nvim";
      rev = "295e21e637f9194a4d2bc34622d324a88b028141";
      hash = "sha256-6t2gdXv+S4xVmncnwFO7rIN64HUqhNaDVfdGlCoos+M=";
    };
    doCheck = false;
  };

  treesitter = vimPlugins.nvim-treesitter.withPlugins (p: with p; [
    go python javascript typescript
    dockerfile bash markdown markdown_inline
    yaml json toml
    html css
  ]);
in
{
  programs.neovim = {
    enable = true;

    sideloadInitLua = true;
    initLua = "vim.g.nix_plugins = true"; # Tell init.lua not to use vim.pack

    plugins = with vimPlugins; [
      tokyonight-nvim       # Colorscheme
      plenary-nvim          # Utils lib
      nvim-lspconfig        # Pre-made LSP configs

      # Formatting & completion
      treesitter            # Parsing and syntax lib
      blink-cmp             # Completion

      # UI
      lualine-nvim          # Status line
      indent-blankline-nvim # Indentation guides
      nvim-colorizer-lua    # Hex color codes preview
      todo-comments-nvim    # Highlight and find TODO comments
      gitsigns-nvim         # Git signs
      aerial-nvim           # Code outline window (symbols)
      which-key-nvim        # Keybinds help menu
      nvim-web-devicons     # Nerd icons

      # Editing
      guess-indent-nvim     # Auto detect indentation width
      nvim-autopairs        # Automatically add closing pairs

      # Misc
      gopher-nvim           # Go utils (e.g :GoIferr)
      better-escape-nvim    # Map jj or jk without delay
      fzf-lua               # Fuzzy
    ];
  };

  xdg.configFile."nvim".source = ../../dotfiles/.config/nvim;
}
