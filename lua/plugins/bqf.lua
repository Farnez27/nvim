return {
	{
		"kevinhwang91/nvim-bqf",
		ft = "qf", -- Only loads when a quickfix window opens
		keys = {
			{ "<leader>cn", "<cmd>cnext<cr>", desc = "Next quickfix item" },
			{ "<leader>cp", "<cmd>cprevious<cr>", desc = "Previous quickfix item" },
		},
		opts = {},
	},
}
