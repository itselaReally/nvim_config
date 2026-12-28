return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		"hrsh7th/cmp-nvim-lsp",
		{ "antosha417/nvim-lsp-file-operations", config = true },
		"nvimdev/lspsaga.nvim",
		"SmiteshP/nvim-navic",
	},
	config = function()
		local capabilities = require("cmp_nvim_lsp").default_capabilities()
		local navic = require("nvim-navic")

		local on_attach = function(client, bufnr)
			if client.server_capabilities.documentSymbolProvider then
				navic.attach(client, bufnr)
			end

			local function map(modes, lhs, rhs, desc)
				vim.keymap.set(modes, lhs, rhs, {
					buffer = bufnr,
					noremap = true,
					silent = true,
					desc = desc,
				})
			end

			map("n", "gR", "<cmd>Telescope lsp_references<CR>", "LSP references")
			map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
			map("n", "gd", "<cmd>Telescope lsp_definitions<CR>", "Go to definition")
			map("n", "gi", "<cmd>Telescope lsp_implementations<CR>", "Go to implementation")
			map("n", "gt", "<cmd>Telescope lsp_type_definitions<CR>", "Go to type definition")
			map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code actions")
			map("n", "<leader>D", "<cmd>Telescope diagnostics bufnr=0<CR>", "Buffer diagnostics")
			map("n", "<leader>,", vim.diagnostic.open_float, "Line diagnostics")
			map("n", "<leader>k", "<cmd>Lspsaga hover_doc<CR>", "Hover documentation")
			map("n", "gp", "<cmd>Lspsaga peek_definition<CR>", "Peek definition")
			map({ "n", "v" }, "<leader>vca", vim.lsp.buf.code_action, "Native code actions")
			map("n", "<leader>rn", "<cmd>Lspsaga rename<CR>", "Rename symbol")
			map("n", "<leader>o", "<cmd>Lspsaga outline<CR>", "Symbol outline")
			map("n", "<leader>rs", "<cmd>LspRestart<CR>", "Restart LSP")
		end

		-- Una sola fuente de configuración para todos los servidores.
		vim.lsp.config("*", {
			capabilities = capabilities,
			on_attach = on_attach,
		})

		vim.diagnostic.config({
			virtual_text = {
				spacing = 2,
				prefix = "●",
				format = function(d)
					-- Para mostrar todos en la línea, reemplaza el return por:
					-- return string.format("[%s] %s", d.source or "diag", d.message)
					return d.message
				end,
			},
			signs = {
				text = {
					[vim.diagnostic.severity.ERROR] = "",
					[vim.diagnostic.severity.WARN] = "",
					[vim.diagnostic.severity.INFO] = "",
					[vim.diagnostic.severity.HINT] = "󰌵",
				},
			},
			underline = true,
			update_in_insert = false,
			severity_sort = true,
			float = {
				border = "rounded",
				source = "if_many",
				header = "",
				prefix = function(diag, i, total)
					local icons = {
						[vim.diagnostic.severity.ERROR] = " ",
						[vim.diagnostic.severity.WARN] = " ",
						[vim.diagnostic.severity.INFO] = " ",
						[vim.diagnostic.severity.HINT] = "󰌵 ",
					}
					local prefix = icons[diag.severity] or "● "
					return string.format("%d/%d %s", i, total, prefix),
						"DiagnosticSign"
							.. vim.diagnostic.severity[diag.severity]:sub(1, 1)
							.. vim.diagnostic.severity[diag.severity]:sub(2):lower()
				end,
				pad_left = 1,
				pad_right = 1,
			},
		})

		vim.lsp.config("lua_ls", {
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

		-- rustaceanvim se encarga de iniciar rust-analyzer. Esta configuración
		-- solo le aporta settings al cliente administrado por rustaceanvim.
		vim.lsp.config("rust_analyzer", {
			settings = {
				["rust-analyzer"] = {
					cargo = { allFeatures = true },
				},
			},
		})

		vim.lsp.config("ts_ls", {
			single_file_support = false,
		})

		vim.lsp.config("clangd", {
			cmd = {
				"clangd",
				"--background-index",
				"--clang-tidy",
				"--header-insertion=iwyu",
				"--completion-style=detailed",
			},
			filetypes = { "c", "cpp", "objc", "objcpp" },
			init_options = {
				usePlaceholders = true,
				completeUnimported = true,
			},
		})

		vim.lsp.config("ruby_lsp", {
			on_attach = function(client, bufnr)
				-- Conform/RuboCop será el único responsable del formato Ruby.
				client.server_capabilities.documentFormattingProvider = false
				client.server_capabilities.documentRangeFormattingProvider = false
				on_attach(client, bufnr)
			end,
			-- No sobrescribimos filetypes: el valor upstream incluye "eruby".
			init_options = { formatter = "none" },
		})

		vim.lsp.config("gopls", {
			settings = {
				gopls = {
					analyses = { unusedparams = true },
					staticcheck = true,
					gofumpt = true,
				},
			},
		})

		vim.lsp.config("pyright", {
			settings = {
				python = {
					analysis = {
						venvPath = ".",
						venv = "venv",
						typeCheckingMode = "basic",
					},
				},
			},
		})

		local servers = {
			"lua_ls",
			"html",
			"cssls",
			"tailwindcss",
			"marksman",
			"pyright",
			"ts_ls",
			"clangd",
			"ruby_lsp",
			"gopls",
			"jdtls",
			"solidity_ls",
		}

		if vim.fn.executable("asm-lsp") == 1 then
			vim.lsp.config("asm_lsp", {
				filetypes = { "asm", "s", "S" },
			})
			table.insert(servers, "asm_lsp")
		end

		-- Intencionalmente no incluimos rust_analyzer aquí: rustaceanvim lo inicia.
		vim.lsp.enable(servers)
	end,
}
