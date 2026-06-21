return {
    {
        "nvim-telescope/telescope.nvim",
        tag = "0.1.8",
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function()
            local telescope = require("telescope")
            local actions = require("telescope.actions")

            telescope.setup({
                defaults = {
                    mappings = {
                        i = {
                            ["<C-s>"] = actions.select_vertical,
                        },
                    },
                    selection_strategy = "reset",
                },
                pickers = {
                    find_files = {
                        hidden = true,
                    },
                },
            })
            local builtin = require("telescope.builtin")

            vim.keymap.set("n", "<leader>fhist", builtin.search_history, { desc = "Search history" })
            vim.keymap.set('n', '<leader><leader>', function()
                require('telescope.builtin').find_files({ hidden = true })
            end, { desc = "Find files (including hidden)" })
            vim.keymap.set("n", "<leader>fg", builtin.live_grep, {})
            vim.keymap.set("n", "<leader>fb", builtin.buffers, {})
            vim.keymap.set("n", "<leader>fh", builtin.help_tags, {})
        end,
    },
}
