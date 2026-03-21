return {
	"mattn/emmet-vim",
	ft = {
		"html",
		"css",
		"javascript",
		"javascriptreact",
		"typescript",
		"typescriptreact",
		"eruby",
		"erb",
		"svelte",
		"vue",
	},
	init = function()
		-- Variables globales de Emmet
		vim.g.user_emmet_leader_key = "<C-z>" -- Trigger: Ctrl+z+,
		vim.g.user_emmet_mode = "a" -- Habilitar en todos los modos

		-- Configuración específica para ERB
		vim.g.user_emmet_settings = {
			eruby = {
				extends = "html",
				snippets = {
					-- Snippets personalizados para Rails
					form = "<%= form_with model: @${1:model} do |f| %>\n\t${2}\n<% end %>",
					link = "<%= link_to '${1:text}', ${2:path} %>",
					img = "<%= image_tag '${1:image.png}', alt: '${2:description}' %>",
				},
			},
			html = {
				snippets = {
					-- Snippets HTML útiles para Rails
					["rails:form"] = "<%= form_with model: @${1:model}, local: true do |f| %>\n\t${2}\n<% end %>",
					["rails:if"] = "<% if ${1:condition} %>\n\t${2}\n<% end %>",
					["rails:each"] = "<% ${1:items}.each do |${2:item}| %>\n\t${3}\n<% end %>",
				},
			},
		}
	end,
	config = function()
		-- Habilitar Emmet solo en modos insert y visual
		vim.api.nvim_create_autocmd("FileType", {
			pattern = {
				"html",
				"eruby",
				"erb",
				"css",
				"javascript",
				"javascriptreact",
				"typescript",
				"typescriptreact",
			},
			callback = function()
				vim.keymap.set("i", "<C-.>,", "<Plug>(emmet-expand-abbr)", { buffer = true, desc = "Emmet expand" })
				vim.keymap.set("i", "<C-z>n", "<Plug>(emmet-move-next)", { buffer = true, desc = "Emmet next point" })
				vim.keymap.set("i", "<C-z>p", "<Plug>(emmet-move-prev)", { buffer = true, desc = "Emmet prev point" })
			end,
		})
	end,
}
