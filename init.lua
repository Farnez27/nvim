require("config.lazy")

vim.opt.shiftwidth = 4            --This sets the tab spacing to be 4 instead of the default 8 spaces
vim.opt.tabstop = 4
vim.opt.number = true             -- This shows the line numbers
vim.opt.relativenumber = true     -- This gives us the relative numbers with respect to the chosen line

vim.opt.clipboard = "unnamedplus" -- This allows us to use 'p' to paste anything copied onto the clipboard i.e. ctrl+c

vim.api.nvim_create_autocmd('TermOpen', {
  group = vim.api.nvim_create_augroup('custom-term-open', { clear = true }),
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
vim.opt.spelllang = { 'en_gb' }

vim.keymap.set('i', '<C-J>', '<Esc>', { noremap = true, silent = true })
