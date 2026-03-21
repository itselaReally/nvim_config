return {
	"jake-stewart/multicursor.nvim",
	branch = "1.0",
	config = function()
		local mc = require("multicursor-nvim")
		mc.setup()
		local set = vim.keymap.set

		-- Crear cursores arriba/abajo con Alt+k / Alt+j
		set({ "n", "x" }, "<A-k>", function()
			mc.lineAddCursor(-1)
		end)
		set({ "n", "x" }, "<A-j>", function()
			mc.lineAddCursor(1)
		end)

		-- Saltar línea sin poner cursor
		set({ "n", "x" }, "<leader><A-k>", function()
			mc.lineSkipCursor(-1)
		end)
		set({ "n", "x" }, "<leader><A-j>", function()
			mc.lineSkipCursor(1)
		end)

		-- Seleccionar palabra bajo el cursor (Ctrl+n visual style)
		set({ "n", "x" }, "<C-n>", function()
			mc.matchAddCursor(1)
		end)

		-- Ratón: Ctrl + Click para añadir cursor
		set("n", "<c-leftmouse>", mc.handleMouse)

		-- Escape limpia los cursores extra
		set("n", "<esc>", function()
			if not mc.cursorsEnabled() then
				mc.enableCursors()
			elseif mc.hasCursors() then
				mc.clearCursors()
			else
				-- Fallback a comportamiento normal de ESC (limpiar highlight search, etc)
				vim.cmd("nohlsearch")
			end
		end)
	end,
}
