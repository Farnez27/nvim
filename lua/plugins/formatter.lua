return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" }, -- Lazy-load right before saving a file
	cmd = { "ConformInfo" },
	keys = {
		{
			"<leader>f",
			function()
				require("conform").format({ async = true, lsp_format = "fallback" })
			end,
			mode = { "n", "v" }, -- Works in Normal mode (whole file) and Visual mode (selection)
			desc = "Format buffer or selection",
		},
	},
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			python = { "ruff_fix", "ruff_format" },
			tex = { "tex-fmt" },
		},
		format_on_save = function(bufnr)
			-- Keep LaTeX manual (<leader>f) so equations/tables don't shift unexpectedly on save
			return {
				timeout_ms = 500,
				lsp_format = "fallback",
			}
		end,
	},
}
