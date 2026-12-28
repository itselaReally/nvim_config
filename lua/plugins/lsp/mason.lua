return {
	"williamboman/mason.nvim",
	dependencies = {
		"neovim/nvim-lspconfig",
		"mason-org/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
	},
	config = function()
		local mason = require("mason")
		local mason_lspconfig = require("mason-lspconfig")
		local mason_tool_installer = require("mason-tool-installer")

		mason.setup({
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		})

		mason_lspconfig.setup({
			ensure_installed = {
				"lua_ls",
				"html",
				"cssls",
				"tailwindcss",
				"marksman",
				"rust_analyzer", -- rustaceanvim lo administra; no se habilita automáticamente.
				"pyright",
				"ts_ls",
				"jdtls",
				"solidity_ls",
				"clangd",
				"asm_lsp",
				"ruby_lsp",
				"gopls",
			},
			automatic_enable = false,
		})

		mason_tool_installer.setup({
			ensure_installed = {
				"codelldb",
				"prettier",
				"stylua",
				"ruff",
				"rustfmt",
				"solhint",
				"eslint_d",
				"checkstyle",
				"clang-format",
				"cpplint",
				"golangci-lint",
				"goimports",
				"rubocop",
				"htmlhint",
				"htmlbeautifier",
				"erb-lint",
			},
		})
	end,
}
