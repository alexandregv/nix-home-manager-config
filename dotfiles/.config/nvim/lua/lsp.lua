local lsp_servers = {
	"lua_ls",
	"stylua",
	"gopls",
	"yamlls",
	"pyright",
	"nixd",
	"ts_ls",
}

if use_mason then
	local tools = {
		"stylua",
		"goimports",
		"golangci-lint",
	}

	require("mason").setup()
	require("mason-lspconfig").setup({ automatic_enable = true, ensure_installed = lsp_servers })
	require("mason-tool-installer").setup({ ensure_installed = tools })
end

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			runtime = {
				version = "LuaJIT",
			},
			format = {
				enable = false, -- Use stylua for formatting
			},
			diagnostics = {
				globals = {
					"vim",
					"require",
				},
			},
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
				ignoreDir = { ".direnv" }, -- Links to whole nixpkgs trees
			},
		},
	},
})
vim.lsp.config('gopls', {
	cmd = { 'gopls', '-remote=auto' }, -- https://github.com/golang/tools/blob/master/gopls/doc/daemon.md
  settings = { -- https://go.dev/gopls/settings
    gopls = {
      semanticTokens = true,
      staticcheck = true,
      gofumpt = true,
      renameMovesSubpackages = true,
      -- analyses = {}, -- https://github.com/golang/tools/blob/master/gopls/doc/analyzers.md
      hints = { -- https://github.com/golang/tools/blob/master/gopls/doc/inlayHints.md
        assignVariableTypes = true,
        compositeLiteralFields = true,
        compositeLiteralTypes = true,
        constantValues = true,
        functionTypeParameters = true,
        ignoredError = true,
        parameterNames = true,
        rangeVariableTypes = true,
      },
    },
  },
})
vim.lsp.config('yamlls', {
	cmd = { 'yaml-schema-router' },
})
vim.lsp.config('pyright', {
	root_markers = { 'pyrightconfig.json', 'pyproject.toml', 'setup.py', 'setup.cfg', '.venv', 'requirements.txt', 'Pipfile', '.git' },
	settings = {
		python = {
			pythonPath = '',
			venvPath = '.',
			venv = '.venv',
			analysis = {
				typeCheckingMode = 'basic',
			},
		},
	},
})

local hm_flake = '(builtins.getFlake "' .. vim.fn.expand('~/.config/home-manager') .. '")'
vim.lsp.config('nixd', {
	settings = { -- https://github.com/nix-community/nixd/blob/main/nixd/docs/configuration.md
		nixd = {
			nixpkgs = { expr = 'import ' .. hm_flake .. '.inputs.nixpkgs { }' },
			formatting = { command = { 'nixfmt' } },
			options = {
				home_manager = { expr = hm_flake .. '.homeConfigurations.reach.options' },
			},
		},
	},
})

vim.lsp.enable(lsp_servers)
vim.lsp.codelens.enable(true)
vim.diagnostic.config({ virtual_text = true, virtual_lines = false })
