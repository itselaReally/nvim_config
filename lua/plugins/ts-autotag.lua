return {
	"windwp/nvim-ts-autotag",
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
			per_filetype = {
				["html"] = { enable_close = true },
				["eruby"] = { enable_close = true, enable_rename = true },
			},
		})
	end,
}
