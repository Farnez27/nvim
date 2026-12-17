-- lua/custom/plugins/mini.lua
return {
	{
		"echasnovski/mini.nvim",
		config = function()
			require("mini.icons").setup()
			local statusline = require("mini.statusline")
			statusline.setup({ use_icons = true })
		end,
	},
	{
		"nvim-mini/mini.pairs",
		version = "*",
		event = "InsertEnter",
		opts = {},
	},
}
