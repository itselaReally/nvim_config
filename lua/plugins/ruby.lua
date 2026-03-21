return {
	{
		"vim-ruby/vim-ruby",
		ft = { "ruby", "erb", "eruby" },
		config = function()
			vim.g.ruby_indent_assignment_style = "variable"
			vim.g.ruby_indent_block_style = "do"
		end,
	},
	{
		"tpope/vim-rails",
		ft = { "ruby", "erb", "eruby", "haml", "slim" },
		dependencies = {
			"tpope/vim-bundler",
		},
		config = function()
			-- Atajos útiles para Rails
			vim.keymap.set("n", "<leader>rr", ":Rails<CR>", { desc = "Rails commands" })
			vim.keymap.set("n", "<leader>rm", ":Rmodel ", { desc = "Go to model" })
			vim.keymap.set("n", "<leader>rc", ":Rcontroller ", { desc = "Go to controller" })
			vim.keymap.set("n", "<leader>rv", ":Rview ", { desc = "Go to view" })
			vim.keymap.set("n", "<leader>rh", ":Rhelper ", { desc = "Go to helper" })
			vim.keymap.set("n", "<leader>rj", ":Rjavascript ", { desc = "Go to javascript" })
			vim.keymap.set("n", "<leader>rs", ":Rstylesheet ", { desc = "Go to stylesheet" })

			-- Alternancia entre archivos relacionados
			vim.keymap.set("n", "<leader>ra", ":A<CR>", { desc = "Rails alternate file" })
			vim.keymap.set("n", "<leader>rt", ":R<CR>", { desc = "Rails related file" })
		end,
	},
	{
		"tpope/vim-bundler",
		ft = { "ruby", "erb", "eruby" },
	},
}
