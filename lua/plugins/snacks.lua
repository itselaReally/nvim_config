-- ~/.config/nvim/lua/plugins/snacks.lua
return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		dashboard = { enabled = true },
		notifier = { enabled = true },
		input = { enabled = true },
		lazygit = { enabled = true },
		quickfile = { enabled = true },
		image = {
			enabled = true,
			backend = "auto", -- ⬅️ IMPORTANTE para WezTerm
			doc = {
				inline = false, -- ⬅️ WezTerm NO soporta inline
				float = true, -- ⬅️ Solo float funciona en WezTerm
				max_width = 80,
				max_height = 40,
			},
			integrations = {
				markdown = {
					enabled = true,
					clear_in_insert_mode = false,
				},
			},
		},
		styles = {
			snacks_image = {
				backdrop = false,
				relative = "cursor",
				border = "rounded",
				zindex = 50,
				keys = {
					["<esc>"] = "close",
					q = "close",
				},
			},
		},
	},
	keys = {
		{
			"<leader>lg",
			function()
				require("snacks").lazygit()
			end,
			desc = "Lazygit",
		},
		{
			"<leader>p",
			function()
				require("snacks").image.paste()
			end,
			desc = "Pegar imagen",
		},
		{
			"<leader>x",
			function()
				for _, win in ipairs(vim.api.nvim_list_wins()) do
					if vim.api.nvim_win_is_valid(win) then
						local config = vim.api.nvim_win_get_config(win)
						if config.relative ~= "" then
							pcall(vim.api.nvim_win_close, win, true)
						end
					end
				end
			end,
			desc = "Cerrar ventanas flotantes",
		},
	},
}
