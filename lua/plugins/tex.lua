return {
	{ "tpope/vim-repeat", event = "VeryLazy" },

	{
		"kylechui/nvim-surround",
		event = "VeryLazy",
		opts = {},
	},

	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = function()
			local autopairs = require("nvim-autopairs")
			local rule = require("nvim-autopairs.rule")
			local cond = require("nvim-autopairs.conds")

			autopairs.setup({})

			autopairs.add_rules({
				rule("$", "$", { "tex", "latex" })
					:with_pair(cond.not_after_text("$")) -- don't create a new pair if the next char is $
					:with_move(function(opts)
						return opts.next_char == opts.char -- jump over the closing $ when you type $
					end)
					:with_cr(cond.none()),
			})

			autopairs.get_rules("`")[1].not_filetypes = { "tex", "latex" }
			autopairs.get_rules("'")[1].not_filetypes = { "tex", "latex", "rust" }
		end,
	},

	{
		"andymass/vim-matchup",
		event = "BufReadPost",
		init = function()
			vim.g.matchup_matchparen_offscreen = {
				method = "popup",
				highlight = "OffScreenPopup",
			}
		end,
		config = function()
			vim.api.nvim_set_hl(0, "OffScreenPopup", {
				fg = "#fe8019",
				bg = "#3c3836",
				italic = true,
			})
		end,
	},

	{ "wellle/targets.vim", event = "VeryLazy" },
}
