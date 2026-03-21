return {
	"nvimdev/lspsaga.nvim",
	event = "LspAttach",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
		"nvim-treesitter/nvim-treesitter",
	},
	config = function()
		require("lspsaga").setup({
			ui = {
				-- Borde "single" es más fino y futurista que el redondeado
				border = "single",
				devicon = true,
				title = false, -- Elimina títulos para un look más limpio
				expand = "⊞", -- Iconos geométricos minimalistas
				collapse = "⊟",
				code_action = "󱐋", -- Icono de rayo minimalista
				actionfix = " ",
				lines = { " ", " ", " ", " ", " " }, -- Líneas invisibles para menos ruido
			},
			hover = {
				max_width = 0.5, -- Más estrecho para que no tape todo
				open_link = "gx",
			},
			definition = {
				width = 0.8,
				height = 0.4,
			},
			rename = {
				in_select = false, -- Look más limpio al renombrar
				auto_save = true,
				keys = {
					quit = "<Esc>", -- Salida rápida
					exec = "<CR>",
				},
			},
			outline = {
				win_position = "right",
				win_with = "",
				win_width = 30,
				show_detail = false, -- Menos texto, más minimalista
				auto_preview = true,
			},
			diagnostic = {
				show_code_action = false, -- Limpia la ventana de diagnóstico
				jump_num_shortcut = false,
				max_width = 0.5,
			},
			symbol_in_winbar = {
				enable = false,
				separator = " › ",
				hide_keyword = true,
				show_file = false,
			},
			lightbulb = {
				enable = false, -- Desactivamos el foco intrusivo
			},
		})
	end,
}
