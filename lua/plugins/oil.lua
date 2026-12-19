return {
	{
		"stevearc/oil.nvim",
		---@module 'oil'
		---@type oil.SetupOpts
		opts = {
			columns = {
				"icon",
			},
			view_options = {
				is_hidden_file = function(name, bufnr)
					return vim.startswith(name, ".")
				end,
			},
			win_options = {
				signcolumn = "yes",
			},
		},
		--Optional dependencies
		dependencies = { {
			"nvim-mini/mini.icons",
			opts = {},
		} },
		config = function(_, opts)
			require("mini.icons").setup()
			require("oil").setup(opts)
		end,
		--dependencies = {nvim-tree/nvim-web-devicons"}, -- use if you prefer nvim-wev-devicons
		-- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations
		lazy = false,
		keys = {
			{ "<space>-", "<cmd>Oil<CR>", desc = "Open parent directory (Oil)" },
			{ "<space>o", "<cmd>leftabove 50vsplit | Oil<CR>", desc = "Oil in 50-column vertical split" },
			{
				"<space>nw",
				function()
					local width = math.floor(vim.o.columns / 2)
					vim.cmd(width .. "vsplit | Oil")
				end,
				desc = "Oil in half-width vertical split",
			},
		},
	},
}
