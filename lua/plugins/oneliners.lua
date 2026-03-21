return {
	"nvim-lua/plenary.nvim", -- Librería base necesaria para muchos plugins
	"TovarishFin/vim-solidity", -- Soporte sintaxis Solidity
	"karb94/neoscroll.nvim", -- Scroll suave

	-- Navegación entre Tmux y Nvim
	{
		"christoomey/vim-tmux-navigator",
		cmd = {
			"TmuxNavigateLeft",
			"TmuxNavigateDown",
			"TmuxNavigateUp",
			"TmuxNavigateRight",
		},
		keys = {
			{ "<C-h>", "<cmd>TmuxNavigateLeft<CR>", desc = "Tmux left" },
			{ "<C-j>", "<cmd>TmuxNavigateDown<CR>", desc = "Tmux down" },
			{ "<C-k>", "<cmd>TmuxNavigateUp<CR>", desc = "Tmux up" },
			{ "<C-l>", "<cmd>TmuxNavigateRight<CR>", desc = "Tmux right" },
		},
	},

	-- Árbol de deshacer (Undo history visual)
	{
		"mbbill/undotree",
		keys = {
			{ "<leader>u", vim.cmd.UndotreeToggle, desc = "Toggle Undotree" },
		},
	},

	-- Resaltado de TODO, FIXME, HACK
	{
		"folke/todo-comments.nvim",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {},
	},

	-- Lista de errores bonita (Trouble)
	{
		"folke/trouble.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		cmd = "Trouble",
		opts = {},
		keys = {
			{ "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>", desc = "Diagnostics (Trouble)" },
			{ "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Buffer Diagnostics (Trouble)" },
		},
	},

	-- Plegado de código avanzado (Folds)
	{
		"kevinhwang91/nvim-ufo",
		dependencies = { "kevinhwang91/promise-async" },
		event = "BufReadPost",
		config = function()
			vim.o.foldcolumn = "0" -- Ocultar columna de fold para limpieza visual
			vim.o.foldlevel = 99
			vim.o.foldlevelstart = 99
			vim.o.foldenable = true

			require("ufo").setup({
				provider_selector = function()
					return { "treesitter", "indent" }
				end,
			})
		end,
	},

	-- Renderizado de Markdown en vivo
	{
		"ellisonleao/glow.nvim",
		cmd = "Glow",
		config = true,
	},

	-- Líneas de indentación
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		opts = {
			indent = { char = "│" },
			scope = { enabled = false }, -- Desactivado scope aquí para que no pelee con mini.indentscope o snacks
		},
	},

	-- Colorizer (Colorea códigos hex #ff0000 y clases tailwind)
	{
		"NvChad/nvim-colorizer.lua",
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			filetypes = { "*" },
			user_default_options = {
				tailwind = true,
				css = true,
				names = false, -- Evita colorear palabras como "Blue" o "Red" en texto normal
				mode = "background",
			},
		},
	},

	-- UI mejorada para inputs y selects (si no usas Snacks para esto)
	{
		"stevearc/dressing.nvim",
		event = "VeryLazy",
		opts = {},
	},
}
