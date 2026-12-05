return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		"hrsh7th/cmp-nvim-lsp",
		{ "antosha417/nvim-lsp-file-operations", config = true },
	},
	config = function()
		local cmp_nvim_lsp = require("cmp_nvim_lsp")
		local keymap = vim.keymap

		local capabilities = cmp_nvim_lsp.default_capabilities()

		local on_attach = function(client, bufnr)
			local opts = { noremap = true, silent = true, buffer = bufnr }

			local navic = require("nvim-navic")
			if client.server_capabilities.documentSymbolProvider then
				navic.attach(client, bufnr)
			end

			opts.desc = "Show LSP references"
			keymap.set("n", "gR", "<cmd>Telescope lsp_references<CR>", opts)
			opts.desc = "Go to declaration"
			keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
			opts.desc = "Show LSP definitions"
			keymap.set("n", "gd", "<cmd>Telescope lsp_definitions<CR>", opts)
			opts.desc = "Show LSP implementations"
			keymap.set("n", "gi", "<cmd>Telescope lsp_implementations<CR>", opts)
			opts.desc = "Show LSP type definitions"
			keymap.set("n", "gt", "<cmd>Telescope lsp_type_definitions<CR>", opts)
			opts.desc = "See available code actions"
			keymap.set({ "n", "v" }, "<leader>vca", vim.lsp.buf.code_action, opts)
			opts.desc = "Show buffer diagnostics"
			keymap.set("n", "<leader>D", "<cmd>Telescope diagnostics bufnr=0<CR>", opts)
			opts.desc = "Show line diagnostics"
			keymap.set("n", "<leader>,", vim.diagnostic.open_float, opts)
			opts.desc = "Lspsaga: Hover Documentation"
			keymap.set("n", "<leader>k", "<cmd>Lspsaga hover_doc<CR>", opts)
			opts.desc = "Lspsaga: Peek Definition"
			keymap.set("n", "gp", "<cmd>Lspsaga peek_definition<CR>", opts)
			opts.desc = "Lspsaga: Code Actions"
			keymap.set({ "n", "v" }, "<leader>ca", "<cmd>Lspsaga code_action<CR>", opts)
			opts.desc = "Lspsaga: Rename"
			keymap.set("n", "<leader>rn", "<cmd>Lspsaga rename<CR>", opts)
			opts.desc = "Lspsaga: Outline"
			keymap.set("n", "<leader>o", "<cmd>Lspsaga outline<CR>", opts)
			opts.desc = "Restart LSP"
			keymap.set("n", "<leader>rs", ":LspRestart<CR>", opts)
		end

		-- Diagnostic signs
		local signs = { Error = " ", Warn = " ", Hint = "󰠠 ", Info = " " }
		for type, icon in pairs(signs) do
			vim.fn.sign_define("DiagnosticSign" .. type, { text = icon, texthl = "DiagnosticSign" .. type, numhl = "" })
		end

		vim.diagnostic.config({
			virtual_text = { prefix = "●", spacing = 2 },
			signs = true,
			underline = true,
			update_in_insert = false,
			severity_sort = true,
			float = {
				focusable = false,
				style = "minimal",
				border = "rounded",
				source = "always",
				header = "",
				prefix = "",
			},
		})

		-- Configuración base para todos los servidores
		local base = { capabilities = capabilities, on_attach = on_attach }

		vim.lsp.config(
			"lua_ls",
			vim.tbl_deep_extend("force", base, {
				settings = {
					Lua = {
						diagnostics = { globals = { "vim" } },
						completion = { callSnippet = "Replace" },
						workspace = {
							library = {
								[vim.fn.expand("$VIMRUNTIME/lua")] = true,
								[vim.fn.stdpath("config") .. "/lua"] = true,
							},
						},
					},
				},
			})
		)

		vim.lsp.config(
			"rust_analyzer",
			vim.tbl_deep_extend("force", base, {
				settings = { ["rust-analyzer"] = { cargo = { allFeatures = true } } },
			})
		)

		vim.lsp.config(
			"ts_ls",
			vim.tbl_deep_extend("force", base, {
				single_file_support = false,
			})
		)

		vim.lsp.config(
			"clangd",
			vim.tbl_deep_extend("force", base, {
				cmd = {
					"clangd",
					"--background-index",
					"--clang-tidy",
					"--header-insertion=iwyu",
					"--completion-style=detailed",
					-- "--function-arg-placeholders",
				},
				filetypes = { "c", "cpp", "objc", "objcpp" },
				init_options = {
					usePlaceholders = true,
					completeUnimported = true,
				},
			})
		)
		vim.lsp.config(
			"ruby_lsp",
			vim.tbl_deep_extend("force", base, {
				on_attach = function(client, bufnr)
					client.server_capabilities.documentFormattingProvider = false
					client.server_capabilities.documentRangeFormattingProvider = false
					on_attach(client, bufnr)
				end,
				filetypes = { "ruby", "erb" },
				init_options = { formatter = "none" },
			})
		)

		vim.lsp.config(
			"gopls",
			vim.tbl_deep_extend("force", base, {
				settings = {
					gopls = {
						analyses = { unusedparams = true },
						staticcheck = true,
						gofumpt = true,
					},
				},
			})
		)

		-- Servidores simples (sin pyright)
		for _, server in ipairs({ "html", "cssls", "tailwindcss", "marksman" }) do
			vim.lsp.config(server, base)
		end

		-- Configuración específica de pyright con soporte para venv
		vim.lsp.config("pyright", vim.tbl_deep_extend("force", base, {
			settings = {
				python = {
					analysis = {
						venvPath = ".",   -- directorio donde está la carpeta 'venv'
						venv = "venv",    -- nombre de tu entorno virtual
						typeCheckingMode = "basic",
					},
				},
			},
		}))

		if vim.fn.executable("asm-lsp") == 1 then
			vim.lsp.config(
				"asm_lsp",
				vim.tbl_deep_extend("force", base, {
					filetypes = { "asm", "s", "S" },
				})
			)
		end

		-- Habilitar todos
		vim.lsp.enable({
			"lua_ls",
			"html",
			"cssls",
			"tailwindcss",
			"marksman",
			"rust_analyzer",
			"pyright",
			"ts_ls",
			"clangd",
			"ruby_lsp",
			"gopls",
		})
	end,
}
