return {
	"stevearc/oil.nvim",
	enabled = true,
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		require("oil").setup({
			default_file_explorer = true,
			columns = { "icon" },
			keymaps = {
				["<C-h>"] = false,
				["<C-c>"] = false,
				["<M-h>"] = "actions.select_split",
				["q"] = "actions.close",
			},
			delete_to_trash = true,
			view_options = {
				show_hidden = true,
			},
			skip_confirm_for_simple_edits = true,
			buf_options = {
				buflisted = false,
				bufhidden = "hide",
			},
			win_options = {
				wrap = false,
				signcolumn = "no",
				cursorcolumn = false,
				foldcolumn = "0",
				spell = false,
				list = false,
				conceallevel = 3,
				concealcursor = "nvic",
			},
			cleanup_delay_ms = 2000,
		})

		-- Atajo para abrir oil desde cualquier lado
		vim.keymap.set("n", "-", function()
			local ft = vim.bo.filetype
			if ft == "oil" or ft == "TelescopePrompt" or ft == "" then
				return
			end
			require("oil").open()
		end, { desc = "Open parent directory" })

		-- Activar cursorline en el buffer de oil
		vim.api.nvim_create_autocmd("FileType", {
			pattern = "oil",
			callback = function()
				vim.opt_local.cursorline = true
			end,
		})
	end,
}
