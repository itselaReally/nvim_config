return {
	"windwp/nvim-ts-autotag",
	event = { "InsertEnter", "BufReadPre" }, -- Agregué BufReadPre para carga más segura
	ft = {
		"html",
		"javascript",
		"typescript",
		"javascriptreact",
		"typescriptreact",
		"svelte",
		"vue",
		"tsx",
		"jsx",
		"xml",
		"php",
		"markdown",
		"eruby",
		"erb",
	},
	config = function()
		require("nvim-ts-autotag").setup({
			opts = {
				enable_close = true,
				enable_rename = true,
				enable_close_on_slash = true,
			},
			-- Esto es clave para archivos mixtos
			per_filetype = {
				["html"] = { enable_close = true },
				["eruby"] = { enable_close = true, enable_rename = true },
			},
		})
	end,
}
