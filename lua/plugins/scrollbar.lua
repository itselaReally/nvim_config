return {
    "petertriho/nvim-scrollbar",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
        scrollbar = {
            visibility = "active",
            thumb = {
                highlight = {
                    bg = "#6e6a86", -- Rose Pine
                },
            },
        },
    },
}
