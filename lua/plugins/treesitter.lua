return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false, -- El plugin actual no admite lazy-loading.
	build = ":TSUpdate",
	dependencies = {
		{ "nvim-treesitter/nvim-treesitter-textobjects", branch = "main" },
	},
	config = function()
		require("nvim-treesitter").setup({
			install_dir = vim.fn.stdpath("data") .. "/site",
		})

		local ts_group = vim.api.nvim_create_augroup("UserTreesitterHighlight", { clear = true })
		vim.api.nvim_create_autocmd("FileType", {
			group = ts_group,
			pattern = {
				"bash", "c", "cpp", "css", "go", "html", "javascript",
				"javascriptreact", "json", "lua", "markdown", "python", "ruby",
				"rust", "solidity", "toml", "tsx", "typescript", "typescriptreact",
				"vim", "vimdoc", "yaml", "eruby",
			},
			callback = function(args)
				-- Algunos filetypes no tendrán parser instalado todavía.
				pcall(vim.treesitter.start, args.buf)
			end,
		})

		local textobjects = require("nvim-treesitter-textobjects")
		textobjects.setup({
			select = {
				lookahead = true,
			},
		})

		local select = require("nvim-treesitter-textobjects.select")
		vim.keymap.set({ "x", "o" }, "af", function()
			select.select_textobject("@function.outer", "textobjects")
		end, { desc = "Select outer function" })
		vim.keymap.set({ "x", "o" }, "if", function()
			select.select_textobject("@function.inner", "textobjects")
		end, { desc = "Select inner function" })
		vim.keymap.set({ "x", "o" }, "ac", function()
			select.select_textobject("@class.outer", "textobjects")
		end, { desc = "Select outer class" })
		vim.keymap.set({ "x", "o" }, "ic", function()
			select.select_textobject("@class.inner", "textobjects")
		end, { desc = "Select inner class" })
	end,
}
