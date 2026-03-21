return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local conform = require("conform")

		conform.setup({
			formatters_by_ft = {
				javascript = { "prettier" },
				typescript = { "prettier" },
				css = { "prettier" },
				html = { "prettier" },
				json = { "prettier" },
				lua = { "stylua" },
				python = { "black", "isort" },
				rust = { "rustfmt" },
				c = { "clang-format" },
				cpp = { "clang-format" },
				ruby = { "rubocop" },
				eruby = { "htmlbeautifier", "erb_lint" },
				go = { "gofmt", "goimports" },
			},
			formatters = {
				erb_lint = {
					args = { "--autocorrect", "--stdin", "$FILENAME" },
				},
				rubocop = {
					-- Agrega --stderr para enviar reportes a stderr y solo código a stdout
					args = { "--auto-correct-all", "--stderr", "--stdin", "$FILENAME" },
					-- Otra opción: usar --format simple para salida minimalista
					-- args = { "--auto-correct-all", "--format", "simple", "--stdin", "$FILENAME" },
				},
			},
			format_on_save = {
				lsp_fallback = false,
				async = false,
				timeout_ms = 3000,
			},
		})

		vim.keymap.set({ "n", "v" }, "<leader>F", function()
			conform.format({
				lsp_fallback = true,
				async = false,
				timeout_ms = 3000,
			})
		end, { desc = "Format file or range" })
	end,
}
