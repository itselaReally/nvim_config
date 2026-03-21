return {
	{
		"nvim-treesitter/nvim-treesitter",
		event = { "BufReadPre", "BufNewFile" },
		build = ":TSUpdate",
		config = function()
			local treesitter = require("nvim-treesitter.configs")
			treesitter.setup({
				highlight = { enable = true },
				indent = { enable = true },
				-- AQUI ES IMPORTANTE AGREGAR LOS PARSERS QUE FALTABAN
				ensure_installed = {
					"json",
					"javascript",
					"typescript",
					"tsx",
					"bash",
					"lua",
					"vim",
					"vimdoc",
					"rust",
					"c",
					"cpp",
					"ruby",
					"go",
					-- Parsers esenciales para .html.erb
					"html", -- Indispensable para que funcione el autotag
					"embedded_template", -- Maneja la mezcla de lenguajes (ERB, EJS)
				},
				incremental_selection = {
					enable = true,
					keymaps = {
						init_selection = "<C-space>",
						node_incremental = "<C-space>",
						scope_incremental = "<C-s>",
						node_decremental = "<C-backspace>",
					},
				},
			})
		end,
	},

	-- Plugin Rainbow (Sin cambios, se ve bien)
	{
		"HiPhish/rainbow-delimiters.nvim",
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			local rainbow_delimiters = require("rainbow-delimiters")
			vim.g.rainbow_delimiters = {
				strategy = {
					[""] = rainbow_delimiters.strategy["global"],
					vim = rainbow_delimiters.strategy["local"],
				},
				query = {
					[""] = "rainbow-delimiters",
					lua = "rainbow-blocks",
				},
			}
		end,
	},

	-- Indent Blankline (Sin cambios)
	{
		"lukas-reineke/indent-blankline.nvim",
		event = { "BufReadPre", "BufNewFile" },
		main = "ibl",
		opts = {
			indent = { char = "│" },
			scope = { enabled = true },
			exclude = {
				filetypes = { "help", "dashboard", "neo-tree", "lazy" },
			},
		},
	},

	-- Treesitter Textobjects (Sin cambios)
	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		config = function()
			require("nvim-treesitter.configs").setup({
				textobjects = {
					select = {
						enable = true,
						lookahead = true,
						keymaps = {
							["af"] = "@function.outer",
							["if"] = "@function.inner",
							["ac"] = "@class.outer",
							["ic"] = "@class.inner",
						},
					},
				},
			})
		end,
	},
}
