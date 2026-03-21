-- Edita tu configuración de auto-session en lua/plugins/session.lua
return {
	"rmagatti/auto-session",
	lazy = false, -- Cambia esto de true a false
	config = function()
		require("auto-session").setup({
			auto_restore = false,
			auto_save = false,
			log_level = "error",
		})
		vim.o.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"
	end,
}
