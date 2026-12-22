return {
	{
		"Vigemus/iron.nvim",
		config = function()
			local iron = require("iron.core")
			local common = require("iron.fts.common")

			iron.setup({
				config = {
					scratch_repl = true,
					repl_definition = {
						python = {
							command = { "ipython", "--no-autoindent" },
							format = common.bracketed_paste_python,
							block_dividers = { "# %%", "#%%" },
						},
					},
					repl_open_cmd = "vertical botright 60 split",
				},
				keymaps = {
					toggle_repl = "<Leader>rr", -- Open/close IPython split
					send_line = "<Leader>rl", -- Run current line
					visual_send = "<Leader>rv", -- Run visual selection
					send_code_block = "<Leader>rb", -- Run current # %% cell
					send_code_block_and_move = "<Leader>rn", -- Run cell & jump to next
					send_file = "<Leader>rf", -- Run entire file
					interrupt = "<Leader>ri", -- Ctrl-C in REPL
					clear = "<Leader>rc", -- Clear REPL screen
				},
			})

			vim.keymap.set("n", "<Leader>rr", function()
				local file_dir = vim.fn.expand("%:p:h")
				if file_dir ~= "" then
					vim.cmd("lcd " .. vim.fn.fnameescape(file_dir))
				end
				vim.cmd("IronRepl")
			end, { desc = "Toggle IPython REPL in current file's directory" })
		end,
	},
	{
		"GCBallesteros/jupytext.nvim",
		config = true, -- Defaults to `# %%` cell format automatically
	},
}
