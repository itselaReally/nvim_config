return {
	"windwp/nvim-autopairs",
	event = { "InsertEnter" },
	dependencies = {
		"hrsh7th/nvim-cmp",
	},
	config = function()
		local autopairs = require("nvim-autopairs")
		local Rule = require("nvim-autopairs.rule")
		local cond = require("nvim-autopairs.conds")

		autopairs.setup({
			check_ts = true, -- Usa treesitter para detectar contexto
			ts_config = {
				lua = { "string" }, -- No autopairs en strings de Lua
				javascript = { "template_string" },
				ruby = { "string", "string_content" },
				eruby = { "string" },
			},
			disable_filetype = { "TelescopePrompt", "vim" },
			fast_wrap = {
				map = "<M-e>",
				chars = { "{", "[", "(", '"', "'" },
				pattern = [=[[%'%"%>%]%)%}%,]]=],
				end_key = "$",
				keys = "qwertyuiopzxcvbnmasdfghjkl",
				check_comma = true,
				highlight = "Search",
				highlight_grey = "Comment",
			},
		})

		-- Integración con nvim-cmp
		local cmp_autopairs = require("nvim-autopairs.completion.cmp")
		local cmp = require("cmp")
		cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())

		-- ============================================
		-- REGLAS ESPECÍFICAS PARA ERB
		-- ============================================

		-- ERB tags: <%= %> y <% %>
		autopairs.add_rules({
			Rule("<%=", "", { "eruby", "erb" }):with_pair(function(opts)
				return opts.next_char ~= ">"
			end),

			Rule("<%", "%>", { "eruby", "erb" }):with_pair(function(opts)
				return opts.next_char ~= ">" and opts.prev_char ~= "="
			end),
		})

		-- NOTA: Para auto-cerrar tags HTML (<div></div>), usa nvim-ts-autotag
		-- nvim-autopairs solo maneja paréntesis, brackets y ERB tags
	end,
}
