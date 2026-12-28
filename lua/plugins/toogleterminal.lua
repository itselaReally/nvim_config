return {
    {
        "akinsho/toggleterm.nvim",
        version = "*",
        event = "VeryLazy",
        keys = {
            { "<leader>T", "<cmd>ToggleTerm<cr>", desc = "Toggle terminal" },
            { "<Esc>", [[<C-\><C-n>]], mode = "t", desc = "Leave terminal input mode" },
        },
        config = function()
            require("toggleterm").setup({
                open_mapping = [[<leader>T]],
                direction = "horizontal",
                size = function(term)
                    if term.direction == "horizontal" then
                        return vim.o.lines * 0.33
                    end
                end,
                start_in_insert = true,
                insert_mappings = false,
                close_on_exit = true,

            })
        end,
    },
}
