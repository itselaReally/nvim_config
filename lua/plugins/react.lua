return {
	-- Snippets para React
	{
		"dsznajder/vscode-es7-javascript-react-snippets",
		build = "npm install && npm run compile",
		ft = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
	},

	-- Mejora navegación en JSX
	{
		"JoosepAlviste/nvim-ts-context-commentstring",
		ft = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
		config = function()
			require("ts_context_commentstring").setup({
				enable_autocmd = false,
			})
		end,
	},

	-- Preview de componentes React
	{
		"David-Kunz/cmp-npm",
		ft = "json",
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			require("cmp-npm").setup({})
		end,
	},
}
