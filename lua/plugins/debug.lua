return {
	{
		"mfussenegger/nvim-dap",
		event = "VeryLazy",
		dependencies = {
			"rcarriga/nvim-dap-ui",
			"theHamsta/nvim-dap-virtual-text",
			"nvim-neotest/nvim-nio",
		},
		config = function()
			local dap = require("dap")
			local dapui = require("dapui")

			-- CodeLLDB adapter
			dap.adapters.codelldb = {
				type = "server",
				port = "${port}",
				executable = {
					command = vim.fn.stdpath("data") .. "/mason/packages/codelldb/extension/adapter/codelldb",
					args = { "--port", "${port}" },
				},
			}

			-- Helper: get executable path
			local function get_rust_executable()
				local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":t")
				local default_path = vim.fn.getcwd() .. "/target/debug/" .. project_name
				return vim.fn.input("Executable: ", default_path, "file")
			end

			local function get_rust_args()
				local input = vim.fn.input("Arguments: ")
				if input == "" then
					return {}
				end
				return vim.split(input, " ", { trimempty = true })
			end

			-- Rust configurations
			dap.configurations.rust = {
				{
					name = "Debug executable",
					type = "codelldb",
					request = "launch",
					program = get_rust_executable,
					cwd = "${workspaceFolder}",
					stopOnEntry = false,
					args = get_rust_args,
					runInTerminal = false,
					console = "integratedTerminal",
				},
				{
					name = "Debug unit test",
					type = "codelldb",
					request = "launch",
					program = function()
						local deps_dir = vim.fn.getcwd() .. "/target/debug/deps/"
						local files = vim.fn.globpath(deps_dir, "*", 0, 1)
						local test_files = {}
						for _, f in ipairs(files) do
							if vim.fn.filereadable(f) == 1 and not f:match("%.d$") and not f:match("%.so$") then
								table.insert(test_files, f)
							end
						end
						if #test_files == 0 then
							return vim.fn.input("Test executable: ", deps_dir, "file")
						end
						print("Available test executables:")
						for i, f in ipairs(test_files) do
							print(string.format("%d: %s", i, vim.fn.fnamemodify(f, ":t")))
						end
						local choice = tonumber(vim.fn.input("Choose (1-" .. #test_files .. "): "))
						if choice and choice >= 1 and choice <= #test_files then
							return test_files[choice]
						end
						return vim.fn.input("Test executable: ", deps_dir, "file")
					end,
					cwd = "${workspaceFolder}",
					stopOnEntry = false,
					args = function()
						local test_name = vim.fn.input("Test filter: ")
						if test_name ~= "" then
							return { "--", "--exact", test_name }
						end
						return {}
					end,
					runInTerminal = false,
					console = "integratedTerminal",
				},
			}

			-- dap-ui setup
			dapui.setup({
				layouts = {
					{
						elements = {
							{ id = "scopes", size = 0.35 },
							{ id = "breakpoints", size = 0.15 },
							{ id = "stacks", size = 0.25 },
							{ id = "watches", size = 0.25 },
						},
						size = 50,
						position = "left",
					},
					{
						elements = {
							{ id = "repl", size = 0.5 },
							{ id = "console", size = 0.5 },
						},
						size = 15,
						position = "bottom",
					},
				},
				controls = {
					enabled = true,
					element = "repl",
				},
				floating = {
					border = "rounded",
				},
			})

			-- Virtual text
			require("nvim-dap-virtual-text").setup({
				enabled = true,
				highlight_changed_variables = true,
				virt_text_pos = vim.fn.has("nvim-0.10") == 1 and "inline" or "eol",
			})

			-- Auto open/close UI
			dap.listeners.before.attach.dapui_config = function()
				dapui.open()
			end
			dap.listeners.before.launch.dapui_config = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated.dapui_config = function()
				dapui.close()
			end
			dap.listeners.before.event_exited.dapui_config = function()
				dapui.close()
			end

			-- Keymaps
			local opts = { noremap = true, silent = true }
			vim.keymap.set("n", "<F5>", dap.continue, opts)
			vim.keymap.set("n", "<S-F5>", dap.terminate, opts)
			vim.keymap.set("n", "<C-S-F5>", dap.restart, opts)
			vim.keymap.set("n", "<C-F5>", dap.run_to_cursor, opts)
			vim.keymap.set("n", "<F9>", dap.toggle_breakpoint, opts)
			vim.keymap.set("n", "<S-F9>", function()
				dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
			end, opts)
			vim.keymap.set("n", "<C-S-F9>", dap.clear_breakpoints, opts)
			vim.keymap.set("n", "<F10>", dap.step_over, opts)
			vim.keymap.set("n", "<F11>", dap.step_into, opts)
			vim.keymap.set("n", "<S-F11>", dap.step_out, opts)
			vim.keymap.set("n", "<F8>", dapui.toggle, opts)
			vim.keymap.set("n", "<S-F8>", function()
				dap.repl.toggle()
			end, opts)
			vim.keymap.set({ "n", "v" }, "<F12>", function()
				dapui.eval()
			end, opts)
			vim.keymap.set({ "n", "v" }, "<S-F12>", function()
				local expr = vim.fn.input("Watch expression: ")
				if expr ~= "" then
					require("dap.ui.widgets").hover(expr)
				end
			end, opts)
			vim.keymap.set("n", "<C-F10>", dap.up, opts)
			vim.keymap.set("n", "<C-F11>", dap.down, opts)

			-- Sign definitions (for breakpoints)
			vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
			vim.fn.sign_define("DapBreakpointCondition", { text = "◉", texthl = "DiagnosticWarn" })
			vim.fn.sign_define("DapLogPoint", { text = "◆", texthl = "DiagnosticInfo" })
			vim.fn.sign_define("DapStopped", { text = "→", texthl = "DiagnosticOk", linehl = "Visual" })

			-- Custom commands
			vim.api.nvim_create_user_command("DapUIToggle", function()
				dapui.toggle()
			end, {})
			vim.api.nvim_create_user_command("DapClearBreakpoints", function()
				dap.clear_breakpoints()
				print("All breakpoints cleared")
			end, {})
		end,
	},
}
