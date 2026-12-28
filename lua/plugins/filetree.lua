-- Configuración minimalista tipo VSCode con transparencia
return {
	"nvim-tree/nvim-tree.lua",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		require("nvim-tree").setup({
			disable_netrw = true,
			hijack_netrw = false,
			hijack_directories = { enable = false },

			view = {
				width = 24, -- Más pequeño que 30, estilo VSCode
				side = "left",
				number = false,
				relativenumber = false,
				adaptive_size = false,
				preserve_window_proportions = true,
			},

			renderer = {
				highlight_git = false,
				highlight_opened_files = "none",
				root_folder_label = false,
				indent_markers = {
					enable = false, -- Sin líneas de indentación, más limpio
				},
				icons = {
					show = {
						file = true,
						folder = true,
						folder_arrow = true,
						git = false,
					},
					glyphs = {
						default = "",
						symlink = "",
						folder = {
							arrow_closed = "> ", -- Flecha más pequeña
							arrow_open = "v ",
							default = "📁",
							open = "📂",
							empty = "📁",
							empty_open = "📂",
							symlink = "🔗",
						},
					},
				},
			},

			filters = {
				dotfiles = false,
				custom = { ".git", "node_modules", ".cache" },
			},

			git = { enable = false },
			actions = {
				open_file = {
					quit_on_open = false,
					resize_window = true,
				},
			},
			diagnostics = { enable = false },
		})

		-- Separador delgado (estilo VSCode)
		vim.opt.fillchars:append({ vert = "│" })

		-- ========== TRANSPARENCIA ==========
		-- Aplica fondo transparente al árbol y a la línea vertical
		vim.api.nvim_set_hl(0, "NvimTreeNormal", { bg = "none" })
		vim.api.nvim_set_hl(0, "NvimTreeNormalNC", { bg = "none" })
		vim.api.nvim_set_hl(0, "NvimTreeWinSeparator", { bg = "none", fg = "#3B4252" }) -- color sutil

		-- Opcional: haz también transparente el fondo de la ventana principal
		-- vim.api.nvim_set_hl(0, "Normal", { bg = "none" })

		-- Keymap para abrir/cerrar (Ctrl+a)
		vim.keymap.set("n", "<C-a>", ":NvimTreeToggle<CR>", { noremap = true, silent = true })
	end,
}
