return {
	-- Mantenemos img-clip para pegar imágenes desde el portapapeles
	{
		"HakonHarnes/img-clip.nvim",
		event = "VeryLazy",
		opts = {
			default = {
				dir_path = "assets/img",
				prompt_for_file_name = true,
				drag_and_drop = {
					enabled = true,
					insert_mode = true,
				},
				use_absolute_path = false,
				relative_to_current_file = true,
			},
		},
		keys = {
			{ "<leader>p", "<cmd>PasteImage<cr>", desc = "Pegar imagen" },
		},
	},
	-- Autocompletado de rutas
	{
		"axelvc/template-string.nvim",
		event = "InsertEnter",
		opts = {},
	},
	{
		"adelarsq/image_preview.nvim",
		event = "VeryLazy",
		config = function()
			require("image_preview").setup()
		end,
	},
}
