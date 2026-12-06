vim.opt_local.shiftwidth = 2
vim.opt_local.tabstop = 2
vim.opt_local.expandtab = true

vim.o.makeprg = "just"

vim.keymap.set("n", "<leader>jc", "<cmd>!just check<cr>", { desc = "flake check" })
vim.keymap.set("n", "<leader>jf", "<cmd>!just fmt<cr>", { desc = "format repo" })
