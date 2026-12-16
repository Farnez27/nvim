return {
	{
		"lervag/vimtex",
		lazy = false, -- we don't want to lazy load VimTeX
		-- tag = "v2.15", -- uncomment to pin to a specific release
		init = function()
			vim.g.vimtex_view_method = "sioyek"
			vim.g.vimtex_view_sioyek_options = "--reuse-window --nofocus"
			vim.g.vimtex_compiler_method = "latexmk"
			vim.g.vimtex_syntax_conceal = {
				spacing = 0, -- keep spacing commands visible
			}
			vim.g.vimtex_compiler_latexmk = {
				aux_dir = "build",
				callback = 1,
				continuous = 1,
				executable = "latexmk",
				options = {
					"-shell-escape",
					"-verbose",
					"-file-line-error",
					"-synctex=1",
					"-interaction=nonstopmode",
				},
			}
		end,
		config = function()
			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("TexConceal", { clear = true }),
				pattern = { "tex", "plaintex" },
				callback = function()
					vim.opt_local.conceallevel = 2
					vim.opt_local.concealcursor = ""
				end,
			})

			vim.api.nvim_create_autocmd("User", {
				group = vim.api.nvim_create_augroup("CleanSynctex", { clear = true }),
				pattern = "VimtexEventQuit",
				callback = function()
					local tex = (vim.b.vimtex and vim.b.vimtex.tex) or vim.fn.expand("%:p")
					local synctex = vim.fn.fnamemodify(tex, ":r") .. ".synctex.gz"
					if vim.fn.filereadable(synctex) == 1 then
						vim.fn.delete(synctex)
					end
				end,
			})

			vim.api.nvim_create_autocmd("User", {
				group = vim.api.nvim_create_augroup("SioyekAutoHighlight", { clear = true }),
				pattern = "VimtexEventCompileSuccess",
				callback = function()
					vim.cmd("VimtexView")
				end,
			})

			local function refocus_terminal()
				vim.defer_fn(function()
					if vim.fn.has("mac") == 1 then
						-- Change "Terminal" if you use iTerm, WezTerm, Ghostty, Kitty, etc.
						vim.fn.jobstart({ "open", "-a", "Terminal" })
					elseif vim.fn.has("win32") == 1 then
						local ps_cmd = table.concat({
							"$p = Get-Process WindowsTerminal, wezterm-gui, alacritty, pwsh, powershell, cmd",
							"-ErrorAction SilentlyContinue | Where-Object { $_.MainWindowHandle -ne 0 } |",
							"Select-Object -First 1;",
							"if ($p) { (New-Object -ComObject WScript.Shell).AppActivate($p.Id) }",
						}, " ")

						vim.fn.jobstart({
							"powershell.exe",
							"-NoProfile",
							"-NonInteractive",
							"-WindowStyle",
							"Hidden",
							"-Command",
							ps_cmd,
						})
					end
				end, 150) -- 150ms delay so it runs after Sioyek grabs focus
			end

			vim.api.nvim_create_autocmd("User", {
				group = vim.api.nvim_create_augroup("SioyekKeepFocus", { clear = true }),
				pattern = "VimtexEventView",
				callback = refocus_terminal,
			})
		end,
	},
}
