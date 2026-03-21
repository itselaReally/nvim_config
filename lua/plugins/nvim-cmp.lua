return {
	"hrsh7th/nvim-cmp",
	event = "InsertEnter",
	dependencies = {
		"hrsh7th/cmp-buffer",
		"hrsh7th/cmp-path",
		"hrsh7th/cmp-nvim-lsp",
		"hrsh7th/cmp-cmdline",
		"saadparwaiz1/cmp_luasnip",
		"onsails/lspkind.nvim",
		"zbirenbaum/copilot-cmp",
	},
	config = function()
		local cmp = require("cmp")
		local lspkind = require("lspkind") -- ¡Asegúrate de requerir esto!

		-- [Tu configuración del Modo Zen se mantiene INTACTA aquí]
		local cmp_enabled = true
		vim.api.nvim_create_user_command("Zen", function()
			cmp_enabled = not cmp_enabled
			if cmp_enabled then
				vim.notify("Modo Zen desactivado - Autocompletado ACTIVADO 🚀", vim.log.levels.INFO)
				cmp.setup.buffer({
					enabled = function()
						return vim.api.nvim_get_mode().mode == "i"
					end,
				})
			else
				vim.notify("Modo Zen activado - Autocompletado DESACTIVADO 🧘", vim.log.levels.WARN)
				cmp.setup.buffer({ enabled = false })
			end
		end, { desc = "Alternar modo Zen" })

		local function cmp_enabled_func()
			if not cmp_enabled then
				return false
			end
			local buftype = vim.api.nvim_buf_get_option(0, "buftype")
			if buftype == "prompt" then
				return false
			end
			return vim.api.nvim_get_mode().mode == "i"
		end

		cmp.setup({
			enabled = cmp_enabled_func,
			window = {
				completion = {
					border = "rounded",
					winhighlight = "Normal:Pmenu,FloatBorder:PmenuBorder,CursorLine:PmenuSel,Search:None",
				},
				documentation = {
					border = "rounded",
					winhighlight = "Normal:Pmenu,FloatBorder:PmenuBorder",
				},
			},
			-- ✅ FORMATTING CORREGIDO: Usa lspkind para mostrar iconos y etiquetas
			formatting = {
				fields = { "kind", "abbr", "menu" },
				format = lspkind.cmp_format({
					mode = "symbol_text",
					maxwidth = 50,
					ellipsis_char = "...",
					symbol_map = {
						Copilot = "", -- Icono para sugerencias de Copilot
					},
					before = function(entry, vim_item)
						-- Asigna etiquetas legibles según la fuente
						vim_item.menu = ({
							copilot = "[AI]", -- Sugerencias de Copilot
							nvim_lsp = "[LSP]", -- Lenguaje Server Protocol
							luasnip = "[Snip]", -- Snippets
							buffer = "[Buf]", -- Buffer actual
							path = "[Path]", -- Rutas de archivos
						})[entry.source.name] or ""
						return vim_item
					end,
				}),
			},
			sources = cmp.config.sources({
				{ name = "nvim_lsp", priority = 1000 },
				{ name = "copilot", priority = 950 },
				{ name = "luasnip", priority = 750 },
				{ name = "path", priority = 500 },
				{ name = "buffer", priority = 250 },
			}),
			mapping = cmp.mapping.preset.insert({
				["<Tab>"] = cmp.mapping(function(fallback)
					if cmp.visible() then
						cmp.select_next_item()
					else
						fallback()
					end
				end, { "i", "s" }),

				["<S-Tab>"] = cmp.mapping(function(fallback)
					if cmp.visible() then
						cmp.select_prev_item()
					else
						fallback()
					end
				end, { "i", "s" }),

				["<C-b>"] = cmp.mapping.scroll_docs(-4),
				["<C-f>"] = cmp.mapping.scroll_docs(4),
				["<C-Space>"] = cmp.mapping.complete(),
				["<C-e>"] = cmp.mapping.abort(),
				-- ❌ ELIMINADO: Mapeo inteligente de <CR>
				-- ❌ ELIMINADO: <C-n> y <C-p>
				["<F12>"] = cmp.mapping(function()
					vim.cmd("Zen")
				end, { "i", "n" }),
			}),
			sorting = {
				priority_weight = 2,
				comparators = {
					require("copilot_cmp.comparators").prioritize,
					cmp.config.compare.offset,
					cmp.config.compare.exact,
					cmp.config.compare.score,
					cmp.config.compare.recently_used,
					cmp.config.compare.locality,
					cmp.config.compare.kind,
					cmp.config.compare.sort_text,
					cmp.config.compare.length,
					cmp.config.compare.order,
				},
			},
			completion = { completeopt = "menu,menuone,noinsert,noselect" },
			experimental = { ghost_text = { hl_group = "Comment" } },
			performance = { debounce = 60, throttle = 30, fetching_timeout = 200 },
		})

		cmp.setup.cmdline(":", {
			mapping = cmp.mapping.preset.cmdline(),
			sources = cmp.config.sources({ { name = "path" }, { name = "cmdline" } }),
			enabled = function()
				local cmdline = vim.fn.getcmdline()
				if cmdline:match("^zen%s*") then
					return false
				end
				return true
			end,
		})

		cmp.setup.cmdline("/", {
			mapping = cmp.mapping.preset.cmdline(),
			sources = { { name = "buffer" } },
		})

		vim.cmd([[
      highlight! CmpItemAbbrDeprecated guibg=NONE gui=strikethrough guifg=#808080
      highlight! CmpItemAbbrMatch guibg=NONE guifg=#569CD6
      highlight! CmpItemAbbrMatchFuzzy guibg=NONE guifg=#569CD6
      highlight! CmpItemKindVariable guibg=NONE guifg=#9CDCFE
      highlight! CmpItemKindInterface guibg=NONE guifg=#9CDCFE
      highlight! CmpItemKindFunction guibg=NONE guifg=#C586C0
      highlight! CmpItemKindKeyword guibg=NONE guifg=#D4D4D4
      highlight! CmpItemKindProperty guibg=NONE guifg=#D4D4D4
      highlight! CmpItemKindUnit guibg=NONE guifg=#D4D4D4
    ]])

		vim.keymap.set("n", "<leader>cz", ":Zen<CR>", { desc = "Alternar modo Zen (autocompletado)" })
		vim.api.nvim_create_autocmd({ "User" }, {
			pattern = "CmpStatusChange",
			callback = function()
				local status = cmp_enabled and "🟢 CMP" or "🔴 CMP"
				vim.o.statusline = vim.o.statusline .. " " .. status
			end,
		})
	end,
}
