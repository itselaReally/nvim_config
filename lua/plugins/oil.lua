-- ~/.config/nvim/lua/plugins/oil.lua
return {
	"stevearc/oil.nvim",
	enabled = true,
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		require("oil").setup({
			default_file_explorer = true,
			columns = {
				"icon",
			},
			keymaps = {
				["<C-h>"] = false,
				["<C-c>"] = false,
				["<M-h>"] = "actions.select_split",
				["q"] = "actions.close",
				-- <leader>M: preview de imagen
				["<leader>m"] = {
					desc = "Previsualizar imagen",
					callback = function()
						local oil = require("oil")
						local entry = oil.get_cursor_entry()
						if entry and entry.name then
							local dir = oil.get_current_dir()
							local path = dir .. entry.name
							local ext = vim.fn.fnamemodify(entry.name, ":e"):lower()
							if vim.tbl_contains({ "png", "jpg", "jpeg", "gif", "webp", "bmp" }, ext) then
								require("image_preview").PreviewImage(path)
							end
						end
					end,
				},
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
			skip_confirmation_for_simple_edits = false,
			prompt_save_on_select_new_entry = false,
			cleanup_delay_ms = 2000,
		})

		vim.keymap.set("n", "-", function()
			local ft = vim.bo.filetype
			if ft == "oil" or ft == "TelescopePrompt" or ft == "" then
				return
			end
			require("oil").open()
		end, { desc = "Open parent directory" })

		vim.api.nvim_create_autocmd({ "BufEnter", "BufLeave" }, {
			callback = function(args)
				if vim.bo[args.buf].filetype == "oil" then
					vim.schedule(function()
						if not vim.api.nvim_buf_is_valid(args.buf) then
							return
						end
					end)
				end
			end,
		})

		vim.api.nvim_create_autocmd("FileType", {
			pattern = "oil",
			callback = function()
				vim.opt_local.cursorline = true
			end,
		})
	end,
}
