-- Stop here on unsupported versions
if vim.fn.has("nvim-0.12") == 0 then
	error("This config requires Neovim 0.12+, found " .. tostring(vim.version()), 0)
end

-- Speedup startup time by byte-compiling Lua files
vim.loader.enable()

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
