return {
	"stevearc/oil.nvim",
	enabled = true,
	lazy = false,
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		require("oil").setup({
			default_file_explorer = true, -- NvimTree controla la apertura de directorios.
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

		-- Abrir Oil al iniciar sin archivos o al iniciar con un directorio.
		vim.api.nvim_create_autocmd("VimEnter", {
			group = vim.api.nvim_create_augroup("OilStartup", { clear = true }),
			callback = function()
				if vim.bo.filetype == "oil" then
					return
				end

				local argc = vim.fn.argc()
				if argc == 0 then
					require("oil").open(vim.fn.getcwd())
				elseif argc == 1 then
					local target = vim.fn.argv(0)
					if vim.fn.isdirectory(target) == 1 then
						require("oil").open(target)
					end
				end
			end,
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
