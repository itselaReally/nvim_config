return {
	{
		"luckasRanarison/tailwind-tools.nvim",
		name = "tailwind-tools",
		build = ":UpdateRemotePlugins",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-telescope/telescope.nvim",
			"neovim/nvim-lspconfig",
		},
		ft = {
			"html",
			"css",
			"scss",
			"javascript",
			"javascriptreact",
			"typescript",
			"typescriptreact",
		},
		opts = {
			document_color = {
				enabled = true,
				kind = "inline", -- "inline" | "foreground" | "background"
				inline_symbol = "󰝤 ",
				debounce = 200,
			},
			conceal = {
				enabled = false,
				min_length = nil,
				symbol = "󱏿",
				highlight = {
					fg = "#38BDF8",
				},
			},
			cmp = {
				highlight = "foreground", -- color en autocompletado
			},
		},
		keys = {
			{ "<leader>ts", "<cmd>TailwindSort<CR>", desc = "Tailwind: Sort classes" },
			{ "<leader>tc", "<cmd>TailwindConcealToggle<CR>", desc = "Tailwind: Toggle conceal" },
			{ "<leader>tn", "<cmd>TailwindNextClass<CR>", desc = "Tailwind: Next class" },
			{ "<leader>tp", "<cmd>TailwindPrevClass<CR>", desc = "Tailwind: Prev class" },
		},
	},
}
