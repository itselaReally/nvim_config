return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	cmd = { "ConformInfo" },

	keys = {
		{
			"<leader>f",
			function()
				require("conform").format({
					async = true,
					lsp_format = "fallback",
				})
			end,
			mode = { "n", "v" },
			desc = "Format file or selection",
		},
	},
	config = function()
		require("conform").setup({
			formatters_by_ft = {
				javascript = { "prettier" },
				javascriptreact = { "prettier" },
				typescript = { "prettier" },
				typescriptreact = { "prettier" },
				css = { "prettier" },
				scss = { "prettier" },
				html = { "prettier" },
				json = { "prettier" },
				jsonc = { "prettier" },
				yaml = { "prettier" },
				markdown = { "prettier" },
				lua = { "stylua" },
				python = { "ruff_organize_imports", "ruff_format" },
				rust = { "rustfmt" },
				c = { "clang-format" },
				cpp = { "clang-format" },
				ruby = { "rubocop" },
				eruby = { "htmlbeautifier" },
				go = { "goimports", "gofmt" },
			},
			formatters = {
				rubocop = {
					args = { "--auto-correct-all", "--stderr", "--stdin", "$FILENAME" },
				},
			},
			-- Se mantiene manual: guardar no modifica archivos inesperadamente.
			format_on_save = false,
		})
	end,
}
