return {
	{
		"mason-org/mason.nvim",
		opts = {
			ui = { border = "rounded" },
		},
	},
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
		opts = {
			ensure_installed = { "lua_ls", "pyright", "texlab" },
		},
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "mason-org/mason.nvim" },
		opts = {
			ensure_installed = {
				"stylua", -- Lua formatter (conform.nvim)
				"ruff", -- Python linter & formatter (conform.nvim)
				"tex-fmt", -- LaTeX formatter (conform.nvim)
				"debugpy", -- Python debugger (nvim-dap-python)
			},
			run_on_start = true,
		},
	},
}
