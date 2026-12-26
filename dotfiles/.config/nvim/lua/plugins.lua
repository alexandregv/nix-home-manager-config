-- Must be set before loading vim-tmux-navigator
vim.g.tmux_navigator_no_mappings = 1 -- Mapped to Alt+hjkl in keymaps.lua
vim.g.tmux_navigator_no_wrap = 1     -- Do not jump around screen edges

vim.pack.add({
	"https://github.com/folke/tokyonight.nvim", -- Colorscheme

	-- LSP
	"https://github.com/neovim/nvim-lspconfig",	-- Pre-made LSP configs

	-- Formatting & completion
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },    -- Parsing and syntax lib
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range('1.*') }, -- Completion

	-- UI
	"https://github.com/nvim-lualine/lualine.nvim",             -- Status line
	"https://github.com/lukas-reineke/indent-blankline.nvim",   -- Identation guides
	"https://github.com/pakosaan/nvim-colorizer.lua",           -- Hex color codes preview (fork, waiting for fix to be merged)
	"https://github.com/folke/todo-comments.nvim",              -- Highlight and find TODO comments
	"https://github.com/lewis6991/gitsigns.nvim.git",           -- Git signs
	"https://github.com/stevearc/aerial.nvim",                  -- Code outline window (symbols)
	"https://github.com/folke/which-key.nvim",                  -- Keybinds help menu
	"https://github.com/nvim-tree/nvim-web-devicons",           -- Nerd icons

	-- Editing
	"https://github.com/NMAC427/guess-indent.nvim",    -- Auto detect indentation width
	"https://github.com/windwp/nvim-autopairs",        -- Automatically add closing pairs

	-- Misc
	"https://github.com/olexsmir/gopher.nvim",         -- Go utils (e.g :GoIferr)
	"https://github.com/max397574/better-escape.nvim", -- Map jj or jk without delay
	"https://github.com/ibhagwan/fzf-lua",             -- Fuzzy
	"https://github.com/christoomey/vim-tmux-navigator", -- Navigate between nvim windows and tmux panes
})

-- Set to true in ../init.lua to use mason + mason-lspconfig + mason-tool-installer. Otherwise, provide binaries yourself.
if use_mason then
	vim.pack.add({
		"https://github.com/mason-org/mason.nvim",                      -- Install external tools (LSPs, linters, etc) easily
		"https://github.com/mason-org/mason-lspconfig.nvim",            -- Use lspconfig names instead of Mason names + automatically enable servers
		"https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim", -- Ensure installation of tools (declaratively)
	})
end

require("better_escape").setup()
require("guess-indent").setup({})
require("gopher").setup({})
require("fzf-lua").register_ui_select()

require("aerial").setup({
	backends = { "lsp", "markdown", "asciidoc", "man" },
	open_automatic = true,
  on_attach = function(bufnr)
    vim.keymap.set("n", "_", "<cmd>AerialPrev<CR>", { buffer = bufnr })
    vim.keymap.set("n", "-", "<cmd>AerialPrev<CR>", { buffer = bufnr })
    vim.keymap.set("n", "+", "<cmd>AerialNext<CR>", { buffer = bufnr })
  end,
})

--- UI
require("colorizer").setup({})
require("nvim-autopairs").setup()
require("todo-comments").setup()
require("ibl").setup()
require("which-key").setup()
require("gitsigns").setup()

-- Macro recording section for Lualine
local function macro_recording()
	local reg = vim.fn.reg_recording()
	return reg ~= "" and "Recording @" .. reg or ""
end
vim.api.nvim_create_autocmd({ "RecordingEnter", "RecordingLeave" }, {
	callback = vim.schedule_wrap(function()
		require("lualine").refresh({ place = { "statusline" } })
	end),
})

require("lualine").setup({
	options = {
		theme = "auto",
		section_separators = "",
		component_separators = "",
		disabled_filetypes = { statusline = { "netrw", "aerial" } },
	},
	sections = {
		lualine_c = { "filename", macro_recording, "%S" },
		lualine_x = { "aerial", "lsp_status", "encoding", "fileformat", "filetype" },
	},
})

require('nvim-treesitter').install({
	'go', 'python', 'javascript', 'typescript',
	'dockerfile', 'bash', 'markdown',
	'yaml', 'json', 'toml',
	'html', 'css',
	'nix',
})
vim.api.nvim_create_autocmd('FileType', {
	callback = function(ev)
		pcall(vim.treesitter.start, ev.buf)
	end,
})

-- https://github.com/onsails/lspkind.nvim/blob/d79a1c3299ad0ef94e255d045bed9fa26025dab6/lua/lspkind/init.lua#L34-L60
require("blink.cmp").setup({
	keymap = { preset = 'enter' }, -- See https://cmp.saghen.dev/installation.html#lazy-nvim and https://cmp.saghen.dev/configuration/keymap.html#presets
	appearance = { nerd_font_variant = 'mono' },
	completion = { documentation = { auto_show = false } },
	sources = { default = { 'lsp', 'path', 'snippets', 'buffer' } },
	fuzzy = { implementation = "prefer_rust_with_warning" },
	cmdline = { enabled = false },
})
