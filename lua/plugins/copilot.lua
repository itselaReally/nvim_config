return {
	-- 1. Motor principal
	{
		"zbirenbaum/copilot.lua",
		cmd = "Copilot",
		event = "InsertEnter",
		config = function()
			require("copilot").setup({
				suggestion = {
					enabled = false,
					auto_trigger = true,
					debounce = 100,
					keymap = {
						accept = "<M-l>", -- Alt+l: Acepta sugerencia COMPLETA
						accept_word = "<M-k>", -- Alt+k: Acepta solo palabra
						accept_line = false,
						next = "<M-]>",
						prev = "<M-[>",
						dismiss = "<M-\\>",
					},
				},
				panel = { enabled = false },
			})
		end,
	},

	-- 2. Integración en el menú de nvim-cmp
	{
		"zbirenbaum/copilot-cmp",
		dependencies = { "copilot.lua" },
		config = function()
			require("copilot_cmp").setup()
		end,
	},
}
