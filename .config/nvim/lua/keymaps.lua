local opts = {
	noremap = true,
	silent = true,
}

vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})
vim.keymap.set("n", "<C-h>", "<C-w>h", { silent = true })
vim.keymap.set("n", "<C-j>", "<C-w>j", { silent = true })
vim.keymap.set("n", "<C-k>", "<C-w>k", { silent = true })
vim.keymap.set("n", "<C-l>", "<C-w>l", { silent = true })
vim.keymap.set("n", "<leader>ass", "<cmd>CellularAutomaton game_of_life<CR>")
vim.keymap.set("n", "<leader>as", "<cmd>CellularAutomaton make_it_rain<CR>")

-- Vertical Split
vim.keymap.set("n", "<leader>v", ":vsplit<CR>", { desc = "Vertical Split" })

-- Horizontal Split
vim.keymap.set("n", "<leader>h", ":split<CR>", { desc = "Horizontal Split" })
