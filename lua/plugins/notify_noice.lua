return {
	{
		"rcarriga/nvim-notify",
		event = "VeryLazy",
		opts = {
			timeout = 3000,
			max_height = function()
				return math.floor(vim.o.lines * 0.75)
			end,
			max_width = function()
				return math.floor(vim.o.columns * 0.75)
			end,
			background_colour = "#000000",
		},
		config = function(_, opts)
			local notify = require("notify")
			notify.setup(opts)
			vim.notify = notify
		end,
	},
	{
		"folke/noice.nvim",
		event = "VeryLazy",
		dependencies = {
			"MunifTanjim/nui.nvim",
			"rcarriga/nvim-notify",
		},
		opts = {
			-- SOLO cmdline flotante
			cmdline = {
				enabled = true,
				view = "cmdline_popup",
			},

			-- DESACTIVA TODOS los mensajes de noice
			messages = {
				enabled = false, -- Esto es clave
			},

			-- Notificaciones normales (opcional)
			notify = {
				enabled = false, -- Si quieres, usa nvim-notify directamente
			},

			lsp = {
				progress = { enabled = false }, -- Desactiva progreso LSP
				signature = { enabled = false },
			},

			presets = {
				bottom_search = false,
				command_palette = false,
				long_message_to_split = false,
				inc_rename = false,
			},

			-- No captures NADA
			routes = {},
		},
		init = function()
			-- Reactiva el showcmd nativo
			vim.opt.showcmd = true
			vim.opt.showcmdloc = "last" -- Abajo a la derecha
		end,
	},
}
