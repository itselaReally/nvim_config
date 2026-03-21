return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons", "catppuccin/nvim" },
	config = function()
		local lualine = require("lualine")
		local lazy_status = require("lazy.status")
		local navic = require("nvim-navic")

		lualine.setup({
			options = {
				theme = "catppuccin-mocha",
				component_separators = { left = "│", right = "│" },
				section_separators = { left = "", right = "" },
				globalstatus = true,
			},
			sections = {
				lualine_a = {
					{
						"mode",
						fmt = function(str)
							local icons = {
								NORMAL = "󰋜",
								INSERT = "󰏫",
								VISUAL = "󰈈",
								["V-LINE"] = "󰈈",
								["V-BLOCK"] = "󰈈",
								REPLACE = "󰏭",
								COMMAND = "󰘳",
								TERMINAL = "",
							}
							return (icons[str] or "󱐋") .. " " .. str
						end,
					},
				},
				lualine_b = {
					{ "branch", icon = "" },
					{ "diff", symbols = { added = " ", modified = " ", removed = " " } },
				},
				lualine_c = {
					{
						"filename",
						path = 0,
						file_status = true,
						shorting_target = 40,
						symbols = { modified = " ●", readonly = " 󰌾", unnamed = "untitled" },
					},
					{
						"diagnostics",
						sources = { "nvim_lsp" },
						symbols = { error = " ", warn = " ", info = " ", hint = "󰌵 " },
					},
				},
				lualine_x = {
					{
						lazy_status.updates,
						cond = lazy_status.has_updates,
						color = { fg = "#f9e2af" },
					},
					{ "encoding", color = { fg = "#cdd6f4" } },
					{ "fileformat", color = { fg = "#cdd6f4" } },
					{ "filetype", colored = true },
				},
				lualine_y = { "progress" },
				lualine_z = { "location" },
			},
			winbar = {
				lualine_c = {
					{
						"filename",
						path = 1,
						symbols = { modified = " ●", readonly = " 󰌾" },
						color = { fg = "#cdd6f4", gui = "bold" },
					},
					{
						function()
							return navic.get_location()
						end,
						cond = function()
							return navic.is_available()
						end,
						color = { fg = "#6c7086", gui = "italic" },
					},
				},
			},
			inactive_winbar = {
				lualine_c = {
					{
						"filename",
						path = 1,
						color = { fg = "#45475a", gui = "italic" },
					},
				},
			},
		})
	end,
}
