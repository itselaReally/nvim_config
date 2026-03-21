return {
	-- 1. PLUGIN PARA RENDERIZAR MARKDOWN
	{
		"MeanderingProgrammer/render-markdown.nvim",
		opts = {
			file_types = { "markdown", "copilot-chat" },
		},
		ft = { "markdown", "copilot-chat" },
	},

	-- 2. COPILOT CHAT
	{
		"CopilotC-Nvim/CopilotChat.nvim",
		branch = "canary",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons",
		},
		cmd = { "CopilotChat", "CopilotChatToggle", "CopilotChatBuffer" },

		-- CONFIGURACIÓN VISUAL Y DE COMPORTAMIENTO
		opts = {
			model = "gpt-4o",

			-- Cabeceras con formato Markdown
			question_header = "##   Usuario ",
			answer_header = "##   Copilot ",
			error_header = "##   Error ",
			separator = "───",

			show_help = false,
			show_folds = false,
			highlight_selection = true,
			auto_insert_mode = true,

			-- Ventana a la derecha con título dinámico
			window = {
				layout = "vertical",
				width = 0.45,
				height = 0.8,
				position = "right",
				border = "rounded",
				title = "   Copilot Chat | Modelo: {model} ",
				title_pos = "center",
			},
		},

		-- ATAJOS DE TECLADO
		keys = {
			{ "<leader>ch", "<cmd>CopilotChatToggle<cr>", desc = "Chat vacío" },
			{ "<leader>c2", "<cmd>CopilotChatBuffer<cr>", desc = "Chat con archivo actual" },
			{ "<leader>c3", ":CopilotChat<cr>", desc = "Chat con selección", mode = "v" },

			-- Guardar sesión
			{
				"<leader>css",
				function()
					local session_name = vim.fn.input("💾 Nombre de la sesión: ")
					if session_name and session_name ~= "" then
						require("CopilotChat").save_session(session_name)
						vim.notify("Sesión guardada: " .. session_name, vim.log.levels.INFO)
					end
				end,
				desc = "Guardar sesión actual",
			},
			-- Cargar sesión
			{
				"<leader>csl",
				function()
					local sessions = require("CopilotChat").list_sessions()
					if #sessions == 0 then
						vim.notify("No hay sesiones guardadas", vim.log.levels.WARN)
						return
					end
					vim.ui.select(sessions, { prompt = "Cargar sesión:" }, function(choice)
						if choice then
							require("CopilotChat").load_session(choice)
						end
					end)
				end,
				desc = "Cargar sesión guardada",
			},
			-- Reiniciar chat
			{
				"<leader>csn",
				function()
					require("CopilotChat").reset()
					vim.notify("🧹 Chat reiniciado", vim.log.levels.INFO)
				end,
				desc = "Nuevo chat (reinicia tokens)",
			},

			-- Chat desde Oil (LA PARTE QUE HAY QUE MODIFICAR)
			{
				"<leader>co",
				function()
					if vim.bo.filetype == "oil" then
						local oil = require("oil")
						local entry = oil.get_cursor_entry()
						local dir = oil.get_current_dir()
						if not entry then
							return
						end

						local prompt = ""
						local title = ""
						if entry.type == "directory" then
							title = "📁 " .. entry.name
							local scan = require("plenary.scandir")
							local files = scan.scan_dir(dir .. entry.name, { depth = 1, add_dirs = false })
							local code_files = {}
							for _, file in ipairs(files) do
								local ext = file:match("^.+(%..+)$")
								-- SOLUCIÓN: AÑADIR ".rb" Y OTRAS EXTENSIONES DE RUBY
								if ext then
									-- Lista de extensiones que quieres cargar
									local valid_exts = {
										-- Lenguajes principales
										".lua",
										".js",
										".ts",
										".py",
										-- Ruby (¡ESTA ES LA QUE FALTABA!)
										".rb",
										".erb",
										".rake",
										".gemspec",
										-- Otros comunes
										".json",
										".md",
										".html",
										".css",
										".scss",
										".sass",
										".less",
										".rs",
										".go",
										".java",
										".cpp",
										".c",
										".h",
										".hpp",
										".sql",
										".yaml",
										".yml",
										".toml",
										".sh",
										".bash",
									}

									-- Convertir a tabla hash para búsqueda rápida
									local ext_table = {}
									for _, e in ipairs(valid_exts) do
										ext_table[e] = true
									end

									if ext_table[ext] then
										table.insert(code_files, file)
									end
								end
							end
							prompt = "CONTEXTO de '" .. entry.name .. "':\n\n📊 Archivos: " .. #code_files .. "\n\n"
							for _, file in ipairs(code_files) do
								local name = vim.fn.fnamemodify(file, ":t")
								local content = vim.fn.readfile(file)
								local lines_to_show = math.min(20, #content)
								prompt = prompt
									.. "### "
									.. name
									.. " ###\n"
									.. table.concat(vim.list_slice(content, 1, lines_to_show), "\n")
									.. "\n\n"
							end
							prompt = prompt .. "---\nContexto cargado. ¿Qué necesitas?"
						else
							title = "📄 " .. entry.name
							local content = vim.fn.readfile(dir .. entry.name)
							prompt = "CONTEXTO de '"
								.. entry.name
								.. "':\n\n"
								.. table.concat(vim.list_slice(content, 1, 50), "\n")
								.. "\n\n---\nContexto cargado."
						end
						require("CopilotChat").ask(prompt, {
							window = { layout = "vertical", title = title },
							model = "gpt-4o-mini",
						})
					else
						require("CopilotChat").toggle()
					end
				end,
				desc = "Chat desde Oil",
			},

			-- Selector de Modelos Seguro
			{
				"<leader>cmm",
				function()
					vim.ui.select({
						"gpt-4o-mini (🚀 Rápido)",
						"gpt-4o (🧠 Inteligente)",
						"claude-3.5-sonnet (🎯 Análisis)",
					}, { prompt = "Selecciona modelo:" }, function(choice)
						if not choice then
							return
						end
						local model_map = {
							["gpt-4o-mini (🚀 Rápido)"] = "gpt-4o-mini",
							["gpt-4o (🧠 Inteligente)"] = "gpt-4o",
							["claude-3.5-sonnet (🎯 Análisis)"] = "claude-3.5-sonnet",
						}
						local model = model_map[choice]
						if model then
							require("CopilotChat").ask("", {
								model = model,
								window = { title = "   Copilot Chat | Modelo: " .. model .. " " },
							})
							vim.notify("✅ Modelo cambiado a: " .. model, vim.log.levels.INFO)
						end
					end)
				end,
				desc = "Seleccionar modelo",
			},
		},

		-- CONFIGURACIÓN FINAL Y COLORES
		config = function(_, opts)
			local chat = require("CopilotChat")
			chat.setup(opts)

			-- COLORES TIPO VS CODE
			vim.api.nvim_set_hl(0, "CopilotChatHeader", {
				fg = "#cdd6f4",
				bg = "#313244",
				bold = true,
			})

			vim.api.nvim_set_hl(0, "CopilotChatSeparator", { fg = "#45475a" })
		end,
	},
}
