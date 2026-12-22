require("config.lazy")

vim.opt.shiftwidth = 4 --This sets the tab spacing to be 4 instead of the default 8 spaces
vim.opt.tabstop = 4
vim.opt.number = true -- This shows the line numbers
vim.opt.relativenumber = true -- This gives us the relative numbers with respect to the chosen line

vim.opt.clipboard = "unnamedplus" -- This allows us to use 'p' to paste anything copied onto the clipboard i.e. ctrl+c

vim.api.nvim_create_autocmd("TermOpen", {
	group = vim.api.nvim_create_augroup("custom-term-open", { clear = true }),
	callback = function()
		vim.opt.number = false
		vim.opt.relativenumber = false
	end,
})

vim.keymap.set("n", "<space>st", function()
	vim.cmd.vnew()
	vim.cmd.term()
	vim.cmd.wincmd("J")
	vim.api.nvim_win_set_height(0, 15)
end)

vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], { silent = true })

vim.opt.spell = true
vim.opt.spelllang = { "en_gb" }
vim.keymap.set("n", "<leader>5", function()
	vim.opt_local.spell = not vim.opt_local.spell:get()
end, { desc = "Toggle spell check" })
vim.keymap.set("n", "<leader>z", "[s1z=``", { desc = "Fix previous spelling mistake" })

vim.keymap.set("i", "<C-J>", "<Esc>", { noremap = true, silent = true })

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.inccommand = "split"

vim.keymap.set("n", "<leader>sr", ":%s/<C-r><C-w>//g<Left><Left>")

vim.opt.splitbelow = true -- split windows below
vim.opt.splitright = true -- split windows right

-- Movement
local keyset = vim.keymap.set
keyset("i", "jk", "<esc>")

keyset("n", "<space>v", "<c-w>v") -- Vertical split
keyset("n", "<space>s", "<c-w>s") -- Horizontal split
keyset("n", "<space>q", "<c-w>q") -- Close current window
keyset("n", "<space>h", "<c-w>h")
keyset("n", "<space>j", "<c-w>j")
keyset("n", "<space>k", "<c-w>k")
keyset("n", "<space>l", "<c-w>l")
keyset("n", "<leader>wh", "<c-w>t<c-h>H")
keyset("n", "<leader>wk", "<c-w>t<c-h>K")
keyset("n", "<down>", ":resize +2<cr>")
keyset("n", "<up>", ":resize -2<cr>")
keyset("n", "<right>", ":vertical resize +2<cr>")
keyset("n", "<left>", ":vertical resize -2<cr>")
keyset("n", "j", "(v:count ? 'j' : 'gj')", { expr = true })
keyset("n", "k", "(v:count ? 'k' : 'gk')", { expr = true })

local autocmd = vim.api.nvim_create_autocmd
vim.api.nvim_create_augroup("Random", { clear = true })

autocmd("VimResized", {
	group = "Random",
	desc = "Keep windows equally resized",
	command = "tabdo wincmd =",
})

autocmd("TermOpen", {
	group = "Random",
	command = "setlocal nonumber norelativenumber signcolumn=no",
})

vim.opt.undofile = true -- save undo history
local keyset = vim.keymap.set
keyset("i", ",", ",<C-g>U")
keyset("i", ".", ".<C-g>U")
keyset("i", "!", "!<C-g>U")
keyset("i", "?", "?<C-g>U")

-- Helper: find project-local .venv / venv first, then fall back to ~/.venv
local function find_python_venv(start_dir, is_win)
	local py_rel = is_win and "Scripts/python.exe" or "bin/python"

	-- Search upward from the file's directory (stopping before ~)
	local matches = vim.fs.find({ ".venv", "venv" }, {
		path = start_dir,
		upward = true,
		stop = vim.fn.expand("~"),
		type = "directory",
	})

	for _, dir in ipairs(matches) do
		if vim.fn.executable(dir .. "/" .. py_rel) == 1 then
			return dir
		end
	end

	-- Fallback to global ~/.venv
	local global_venv = vim.fn.expand("~/.venv")
	if vim.fn.executable(global_venv .. "/" .. py_rel) == 1 then
		return global_venv
	end

	return nil
end

-- For python
vim.api.nvim_create_autocmd("FileType", {
	pattern = "python",
	once = true,
	callback = function(args)
		local is_win = vim.fn.has("win32") == 1

		-- Get the directory of the opened file (fall back to cwd for unsaved buffers)
		local buf_name = vim.api.nvim_buf_get_name(args.buf)
		local file_dir = buf_name ~= "" and vim.fn.fnamemodify(buf_name, ":p:h") or vim.fn.getcwd()

		local venv = find_python_venv(file_dir, is_win)
		if not venv then
			return
		end

		if is_win then
			venv = venv:gsub("/", "\\")
		end

		local bin_dir = is_win and (venv .. "\\Scripts") or (venv .. "/bin")
		local path_sep = is_win and ";" or ":"

		-- Set env vars so Neovim & your Python LSP recognize the venv
		vim.env.VIRTUAL_ENV = venv
		vim.env.PATH = bin_dir .. path_sep .. vim.env.PATH
		vim.notify("Using Python venv: " .. venv, vim.log.levels.INFO)

		-- Open a bottom terminal split in file_dir, activate the venv, and jump back
		vim.schedule(function()
			vim.cmd("botright 12split")
			vim.cmd("lcd " .. vim.fn.fnameescape(file_dir))
			vim.cmd("terminal")

			local cmd
			if is_win then
				local shell = vim.o.shell:lower()
				if shell:find("pwsh") or shell:find("powershell") then
					cmd = '& "' .. bin_dir .. '\\Activate.ps1"; Clear-Host\r\n'
				else
					cmd = '"' .. bin_dir .. '\\activate.bat" && cls\r\n'
				end
			else
				cmd = 'source "' .. bin_dir .. '/activate" && clear\n'
			end

			vim.fn.chansend(vim.b.terminal_job_id, cmd)
			vim.cmd("wincmd p")
		end)
	end,
})

vim.keymap.set("n", "<leader>cf", function()
	local name = vim.fn.expand("%:t")
	vim.fn.setreg("+", name)
	vim.notify("Copied filename: " .. name)
end, { desc = "Copy file name" })
