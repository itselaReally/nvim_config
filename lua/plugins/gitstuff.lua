return {
	-- Permite ver TODO el historial de un archivo o comparar ramas gráficamente
	{
		"sindrets/diffview.nvim",
		cmd = { "DiffviewOpen", "DiffviewFileHistory" },
		keys = {
			{ "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Diff View Open" },
			{ "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "File History (Current File)" },
			{ "<leader>gB", "<cmd>DiffviewOpen origin/main...HEAD<cr>", desc = "Diff vs Main" },
		},
	},
	--Fugitive: El cliente de Git clásico y potente
	{
		"tpope/vim-fugitive",
		config = function()
			vim.keymap.set("n", "<leader>gg", vim.cmd.Git, { desc = "Git Status (Fugitive)" })

			-- Autocomando para limpiar keymaps solo dentro de buffers de fugitive
			local myFugitive = vim.api.nvim_create_augroup("myFugitive", { clear = true })
			vim.api.nvim_create_autocmd("BufWinEnter", {
				group = myFugitive,
				pattern = "*",
				callback = function()
					if vim.bo.ft ~= "fugitive" then
						return
					end

					local opts = { buffer = true, remap = false }
					vim.keymap.set("n", "<leader>P", function()
						vim.cmd.Git("push")
					end, opts)
					-- Pull con rebase por defecto (más limpio para el historial)
					vim.keymap.set("n", "<leader>p", function()
						vim.cmd.Git({ "pull", "--rebase" })
					end, opts)
					-- Configurar upstream fácilmente
					vim.keymap.set("n", "<leader>t", ":Git push -u origin ", opts)
				end,
			})
		end,
	},

	{
		"lewis6991/gitsigns.nvim",
		opts = {
			-- Muestra quién hizo el cambio al final de la línea (muy útil en infra-as-code)
			current_line_blame = true,
			current_line_blame_opts = {
				virt_text = true,
				virt_text_pos = "eol", -- al final de la línea
				delay = 500,
			},
			on_attach = function(bufnr)
				local gs = package.loaded.gitsigns
				local function map(mode, l, r, desc)
					vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
				end

				map("n", "]h", gs.next_hunk, "Next Change")
				map("n", "[h", gs.prev_hunk, "Prev Change")
				map("n", "<leader>gp", gs.preview_hunk, "Preview Change")
				map("n", "<leader>gr", gs.reset_hunk, "Reset Change")
			end,
		},
	},
	-- 3. Git Conflict: Resaltado visual cuando hay conflictos de merge
	{
		"akinsho/git-conflict.nvim",
		version = "*",
		config = true,
	},
}
