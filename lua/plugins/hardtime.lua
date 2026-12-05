return {
	"m4xshen/hardtime.nvim",
	dependencies = { "MunifTanjim/nui.nvim" },
	event = "VeryLazy",
	config = function()
		require("hardtime").setup({
			max_time = 1000,
			max_count = 3,
			disable_mouse = false,
			hint = true,
			notification = true,
			disabled_filetypes = { "undotree", "trouble", "lazy", "mason", "oil", "help" },
			restricted_keys = {
				["h"] = { "n", "x" },
				["j"] = { "n", "x" },
				["k"] = { "n", "x" },
				["l"] = { "n", "x" },
				["<Up>"] = { "n", "x" },
				["<Down>"] = { "n", "x" },
				["<Left>"] = { "n", "x" },
				["<Right>"] = { "n", "x" },
			},
			disabled_keys = {
				["<Up>"] = { "n", "x" }, -- solo bloquea en normal y visual
				["<Down>"] = { "n", "x" },
				["<Left>"] = { "n", "x" },
				["<Right>"] = { "n", "x" },
			},
		})
	end,
}
