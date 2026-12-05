return {
    "petertriho/nvim-scrollbar",
    config = function()
        require("scrollbar").setup({
            show_in_active_only = true,
            handle = { color = "#6e6a86" }, -- rosé pine
        })
    end,
}
