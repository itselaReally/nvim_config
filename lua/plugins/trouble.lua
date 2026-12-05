return{
    "folke/trouble.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    cmd = "Trouble",
    opts = {
        auto_close = true,      -- se cierra solo si no hay errores
        auto_preview = true,    -- preview del error al moverte
        focus = true,           -- el cursor va directo a trouble al abrirlo
    },
    keys = {
        -- Errores de todo el proyecto
        { "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>", desc = "Diagnostics (proyecto)" },
        -- Errores solo del archivo actual
        { "<leader>xb", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Diagnostics (buffer)" },
        -- TODOs del proyecto (se integra con todo-comments que ya tienes)
        { "<leader>xt", "<cmd>Trouble todo toggle<CR>", desc = "TODOs" },
        -- Referencias de un símbolo (como LSP references pero bonito)
        { "<leader>xr", "<cmd>Trouble lsp_references toggle<CR>", desc = "Referencias LSP" },
        -- Navegar al siguiente/anterior error sin abrir el panel
        { "]x", "<cmd>Trouble diagnostics next<CR>", desc = "Siguiente error" },
        { "[x", "<cmd>Trouble diagnostics prev<CR>", desc = "Error anterior" },
    },
}
