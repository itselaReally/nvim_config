return {
	"mfussenegger/nvim-lint",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local lint = require("lint")

		lint.linters_by_ft = {
			javascript = { "eslint_d" },
			typescript = { "eslint_d" },
			javascriptreact = { "eslint_d" },
			typescriptreact = { "eslint_d" },
			python = { "ruff" },
			solidity = { "solhint" },
			java = { "checkstyle" },
			c = { "cpplint" },
			cpp = { "cpplint" },
			ruby = { "rubocop" },
			eruby = { "erb_lint" },
			html = { "htmlhint" },
			go = { "golangcilint" },
		}

		local lint_group = vim.api.nvim_create_augroup("UserLint", { clear = true })	
		vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave" }, {
			group = lint_group,
			callback = function()
				if vim.bo.buftype == "" and vim.api.nvim_buf_get_name(0) ~= "" then
					lint.try_lint()
				end
			end,
		})

		vim.keymap.set("n", "<leader>l", function()
			lint.try_lint()
		end, { desc = "Lint current file" })
	end,
}
