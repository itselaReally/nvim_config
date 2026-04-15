return {
    "dhleong/trot.nvim",
    config = function()
        vim.keymap.set("n", "<leader>K", function()
            require("trot").search(nil, nil, require("telescope.themes").get_cursor({
                layout_config = {
                    width = 0.6,
                    height = 0.5,
                },
                winblend = 0,
            }))
        end)
    end,
}
