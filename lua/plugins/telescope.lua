--Note: to fully use this, you need to run winget install BurntSushi.ripgrep.MSVC and winget install sharkdp.fd
--Those are the external dependencies that telescope.nvim will use, but are optional
--Also fzf has a problem where it doesn't install the .dll file. So you need to first install zig with winget install zig.zig
--Then you need to mkdir build in the telescope-fzf-native.nvim directory
--Finally then you run the command zig cc -O3 -Wall -Werror -fpic -std=gnu99 -shared src/fzf.c -o build/libfzf.dll
--That should allow this to run smoothly.
return {
	{
		"nvim-telescope/telescope.nvim",
		tag = "v0.2.0",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
		},
		config = function()
			require("telescope").setup({
				pickers = {
					find_files = {
						theme = "ivy",
					},
				},
				extensions = {
					fzf = {},
				},
			})

			require("telescope").load_extension("fzf")

			vim.keymap.set("n", "<space>fh", require("telescope.builtin").help_tags)
			vim.keymap.set("n", "<space>ff", require("telescope.builtin").find_files) --This sets the key binds to find files in the current directory.
			vim.keymap.set("n", "<space>fg", require("telescope.builtin").live_grep) --This sets the key binds to find files in the current directory.
			vim.keymap.set("n", "<space>en", function()
				require("telescope.builtin").find_files({
					cwd = vim.fn.stdpath("config"),
				})
			end) --This is for editing any config files for nvim. So if you need to edit a config file, then use this and it brings you to the directory of the config files.
		end,
	},
	{
		"nvim-telescope/telescope-ui-select.nvim",
		config = function()
			-- This is your opts table
			require("telescope").setup({
				extensions = {
					["ui-select"] = {
						require("telescope.themes").get_dropdown({}),
					},
				},
			})
			require("telescope").load_extension("ui-select")
		end,
	},
}
