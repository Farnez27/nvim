return {
	{
		"lervag/vimtex",
		lazy = false, -- we don't want to lazy load VimTeX
		-- tag = "v2.15", -- uncomment to pin to a specific release
		init = function()
			vim.g.vimtex_compiler_method = "latexmk"
			vim.g.vimtex_syntax_conceal = {
				spacing = 0, -- keep spacing commands visible
			}

			local is_win = vim.fn.has("win32") == 1

			if is_win then
				-- Windows: exact SumatraPDF setup from your previous config
				vim.g.vimtex_view_method = "general"
				vim.g.vimtex_view_general_viewer = "C:/Users/vince/AppData/Local/SumatraPDF/SumatraPDF.exe"
				vim.g.vimtex_view_general_options = '-reuse-instance -forward-search "@tex" @line "@pdf"'
			else
				-- macOS: Sioyek
				vim.g.vimtex_view_method = "sioyek"
				vim.g.vimtex_view_sioyek_options = "--reuse-window --nofocus"
			end

			vim.g.vimtex_compiler_latexmk = {
				-- Windows uses out_dir so .pdf and .synctex.gz stay together in build/
				-- macOS keeps aux_dir = "build"
				out_dir = is_win and "build" or "",
				aux_dir = is_win and "" or "build",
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

			-- macOS only: Sioyek auto-highlight and terminal refocusing
			if vim.fn.has("mac") == 1 then
				vim.api.nvim_create_autocmd("User", {
					group = vim.api.nvim_create_augroup("SioyekAutoHighlight", { clear = true }),
					pattern = "VimtexEventCompileSuccess",
					callback = function()
						vim.cmd("VimtexView")
					end,
				})

				local function refocus_terminal()
					vim.defer_fn(function()
						-- Change "Terminal" if you use iTerm, WezTerm, Ghostty, Kitty, etc.
						vim.fn.jobstart({ "open", "-a", "Terminal" })
					end, 150)
				end

				vim.api.nvim_create_autocmd("User", {
					group = vim.api.nvim_create_augroup("SioyekKeepFocus", { clear = true }),
					pattern = "VimtexEventView",
					callback = refocus_terminal,
				})
			end
		end,
	},
}
