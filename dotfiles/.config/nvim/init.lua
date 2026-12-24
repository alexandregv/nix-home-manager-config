-- Stop here on unsupported versions
if vim.fn.has("nvim-0.12") == 0 then
	error("This config requires Neovim 0.12+, found " .. tostring(vim.version()), 0)
end

-- Set by Home Manager, which provides the plugins (see modules/programs/nvim.nix). Otherwise, install them with vim.pack.
use_pack = not vim.g.nix_plugins

-- Speedup startup time by byte-compiling Lua files
-- Not with Nix: files in the store all have the same mtime, so the cache could be stale
if use_pack then
	vim.loader.enable()
end

-- Set to true to use mason + mason-lspconfig + mason-tool-installer. Otherwise, provide binaries yourself.
use_mason = false

require("ui")
require("options")
require("netrw")
require("plugins")
require("lsp")
require("keymaps")
require("terminal")
require("quit")

vim.cmd.colorscheme("tokyonight-storm")
