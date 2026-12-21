return {
	{
		"neovim/nvim-lspconfig",
		dependencies = { "saghen/blink.cmp" },
		config = function()
			local capabilities = require("blink.cmp").get_lsp_capabilities()

			-- 1. Lua LSP config
			vim.lsp.config("lua_ls", { -- vim.lsp.config here just activates the lsp
				capabilities = capabilities,
				cmd = { "lua-language-server" }, -- This tells cmd the name of the lsp that it's looking for I think
				filetypes = { "lua" }, --This is getting nvim to ONLY activate the function when the file is a lua file
				on_init = function(client)
					if client.workspace_folders then
						local path = client.workspace_folders[1].name
						if
							path ~= vim.fn.stdpath("config")
							and (vim.uv.fs_stat(path .. "/.luarc.json") or vim.uv.fs_stat(path .. "/.luarc.jsonc"))
						then
							return
						end
					end
					client.config.settings.Lua = vim.tbl_deep_extend("force", client.config.settings.Lua or {}, {
						runtime = {
							version = "LuaJIT",
							path = {
								"lua/?.lua",
								"lua/?/init.lua",
							},
						},
						workspace = {
							checkThirdParty = false,
							library = {
								vim.env.VIMRUNTIME,
							},
						},
					})
				end,
				settings = {
					Lua = {},
				},
			})
			vim.lsp.enable("lua_ls")

			-- 2. Python LSP config
			local venv_name = ".venv" -- Change this to your home venv folder name (e.g. "venv", ".venv")
			local is_win = vim.fn.has("win32") == 1
			local home_python = vim.fn.expand("~/" .. venv_name .. (is_win and "/Scripts/python.exe" or "/bin/python"))

			vim.lsp.config("pyright", {
				capabilities = capabilities,
				cmd = { "pyright-langserver", "--stdio" },
				filetypes = { "python" },
				settings = {
					python = {
						pythonPath = vim.fn.filereadable(home_python) == 1 and home_python or nil,
						analysis = {
							autoSearchPaths = true,
							useLibraryCodeForTypes = true,
							diagnosticMode = "workspace", -- Analyzes the whole project
							typeCheckingMode = "basic", -- "off", "basic", or "strict"
						},
					},
				},
			})
			vim.lsp.enable("pyright")

			-- 3. LaTeX LSP config
			vim.lsp.config("texlab", {
				capabilities = capabilities,
				cmd = { "texlab" },
				filetypes = { "tex", "bib" },
				settings = {
					texlab = {
						build = {
							onSave = false,
						},
					},
				},
			})
			vim.lsp.enable("texlab")

			-- These are the shared configs for all lsps
			-- vim.api.nvim_create_autocmd('LspAttach', {
			-- 	group = vim.api.nvim_create_augroup('my.lsp', {}),
			-- 	callback = function(args)
			-- 		local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
			-- 		if client:supports_method('textDocument/implementation') then
			-- 			-- Create a keymap for vim.lsp.buf.implementation ...
			-- 		end
			--
			-- 		-- Enable auto-completion. Note: Use CTRL-Y to select an item. |complete_CTRL-Y|
			-- 		--if client:supports_method('textDocument/completion') then
			-- 		-- Optional: trigger autocompletion on EVERY keypress. May be slow!
			-- 		-- local chars = {}; for i = 32, 126 do table.insert(chars, string.char(i)) end
			-- 		-- client.server_capabilities.completionProvider.triggerCharacters = chars
			--
			-- 		-- vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
			-- 		--end
			--
			-- 		-- Auto-format ("lint") on save.
			-- 		-- Usually not needed if server supports "textDocument/willSaveWaitUntil".
			-- 		if not client:supports_method('textDocument/willSaveWaitUntil')
			-- 			and client:supports_method('textDocument/formatting') then
			-- 			vim.api.nvim_create_autocmd('BufWritePre', {
			-- 				group = vim.api.nvim_create_augroup('my.lsp', { clear = false }),
			-- 				buffer = args.buf,
			-- 				callback = function()
			-- 					vim.lsp.buf.format({
			-- 						bufnr = args.buf,
			-- 						id = client.id,
			-- 						timeout_ms = 1000,
			-- 						options = {
			-- 							tabSize = vim.bo[args.buf].shiftwidth,
			-- 							insertSpaces = vim.bo[args.buf].expandtab,
			-- 						}
			-- 					})
			-- 				end,
			-- 			})
			-- 		end
			-- 	end,
			-- })
			vim.lsp.enable("lua_ls")
			vim.diagnostic.config({
				virtual_text = {
					prefix = "■", -- or '●' or whatever symbol you like
					spacing = 4,
				},
				signs = true,
				underline = true,
				update_in_insert = false,
			})

			vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
			vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
			vim.keymap.set({ "n" }, "<space>ca", vim.lsp.buf.code_action, {})
		end,
	},
}
