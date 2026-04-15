return {
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"rcarriga/nvim-dap-ui",
			"theHamsta/nvim-dap-virtual-text",
			"nvim-neotest/nvim-nio",
		},
		config = function()
			local dap = require("dap")
			local dapui = require("dapui")

			-- ============================================
			-- CODELLDB (mejor para macOS)
			-- ============================================
			dap.adapters.codelldb = {
				type = "server",
				port = "${port}",
				executable = {
					command = vim.fn.stdpath("data") .. "/mason/packages/codelldb/extension/adapter/codelldb",
					args = { "--port", "${port}" },
				},
			}

			-- ============================================
			-- CONFIGURACIONES PARA C/C++
			-- ============================================
			local function get_executable()
				-- Buscar ejecutables automáticamente
				local paths = {
					vim.fn.getcwd() .. "/build/",
					vim.fn.getcwd() .. "/cmake-build-debug/",
					vim.fn.getcwd() .. "/out/",
					vim.fn.getcwd() .. "/bin/",
					vim.fn.getcwd() .. "/",
				}

				for _, path in ipairs(paths) do
					if vim.fn.isdirectory(path) == 1 then
						return vim.fn.input("Executable: ", path, "file")
					end
				end

				return vim.fn.input("Executable: ", vim.fn.getcwd() .. "/", "file")
			end

			local function get_args()
				local input = vim.fn.input("Arguments: ")
				if input == "" then
					return {}
				end
				return vim.split(input, " ", { trimempty = true })
			end

			-- Configuración completa estilo CLion
			dap.configurations.cpp = {
				{
					name = "🚀 Launch",
					type = "codelldb",
					request = "launch",
					program = get_executable,
					cwd = "${workspaceFolder}",
					stopOnEntry = false,
					args = get_args,
					runInTerminal = false,
					console = "integratedTerminal",
				},
				{
					name = "🚀 Launch (stop at main)",
					type = "codelldb",
					request = "launch",
					program = get_executable,
					cwd = "${workspaceFolder}",
					stopOnEntry = true,
					args = get_args,
					runInTerminal = false,
					console = "integratedTerminal",
				},
				{
					name = "🚀 Launch with input file",
					type = "codelldb",
					request = "launch",
					program = get_executable,
					cwd = "${workspaceFolder}",
					args = function()
						local file = vim.fn.input("Input file: ", vim.fn.getcwd() .. "/", "file")
						return { file }
					end,
					stopOnEntry = false,
					runInTerminal = false,
					console = "integratedTerminal",
				},
				{
					name = "🔗 Attach to process",
					type = "codelldb",
					request = "attach",
					pid = function()
						local output = vim.fn.system("ps aux | grep -v grep")
						print(output)
						return tonumber(vim.fn.input("Process ID: "))
					end,
					cwd = "${workspaceFolder}",
				},
				{
					name = "🧪 Launch with sanitizers",
					type = "codelldb",
					request = "launch",
					program = get_executable,
					cwd = "${workspaceFolder}",
					args = get_args,
					stopOnEntry = false,
					env = {
						ASAN_OPTIONS = "detect_leaks=1:halt_on_error=0",
						UBSAN_OPTIONS = "print_stacktrace=1",
					},
					runInTerminal = false,
					console = "integratedTerminal",
				},
			}

			-- Copiar para C
			dap.configurations.c = dap.configurations.cpp

			-- ============================================
			-- DAP UI (estilo CLion)
			-- ============================================
			dapui.setup({
				icons = {
					expanded = "▾",
					collapsed = "▸",
					current_frame = "▶",
				},
				mappings = {
					expand = { "<CR>", "<2-LeftMouse>" },
					open = "o",
					remove = "d",
					edit = "e",
					repl = "r",
					toggle = "t",
				},
				expand_lines = true,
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
					icons = {
						pause = "⏸",
						play = "▶",
						step_into = "⏎",
						step_over = "⏭",
						step_out = "⏮",
						step_back = "↶",
						run_last = "▶▶",
						terminate = "⏹",
						disconnect = "⏏",
					},
				},
				floating = {
					max_height = 0.9,
					max_width = 0.9,
					border = "rounded",
					mappings = {
						close = { "q", "<Esc>" },
					},
				},
				windows = { indent = 1 },
				render = {
					max_type_length = nil,
					max_value_lines = 100,
				},
			})

			-- ============================================
			-- VIRTUAL TEXT (valores inline)
			-- ============================================
			require("nvim-dap-virtual-text").setup({
				enabled = true,
				enabled_commands = true,
				highlight_changed_variables = true,
				highlight_new_as_changed = true,
				show_stop_reason = true,
				commented = false,
				only_first_definition = true,
				all_references = false,
				clear_on_continue = false,
				display_callback = function(variable, buf, stackframe, node, options)
					if options.virt_text_pos == "inline" then
						return " = " .. variable.value
					else
						return variable.name .. " = " .. variable.value
					end
				end,
				virt_text_pos = vim.fn.has("nvim-0.10") == 1 and "inline" or "eol",
				all_frames = false,
				virt_lines = false,
				virt_text_win_col = nil,
			})

			-- ============================================
			-- AUTO OPEN/CLOSE UI
			-- ============================================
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

			-- ============================================
			-- KEYMAPS PROFESIONALES (estilo CLion/Visual Studio)
			-- ============================================
			local opts = { noremap = true, silent = true }

			-- === EXECUTION CONTROL ===
			vim.keymap.set("n", "<F5>", dap.continue, opts) -- Run/Continue
			vim.keymap.set("n", "<S-F5>", dap.terminate, opts) -- Stop
			vim.keymap.set("n", "<C-S-F5>", dap.restart, opts) -- Restart
			vim.keymap.set("n", "<C-F5>", dap.run_to_cursor, opts) -- Run to Cursor

			-- === BREAKPOINTS ===
			vim.keymap.set("n", "<F9>", dap.toggle_breakpoint, opts) -- Toggle Breakpoint
			vim.keymap.set("n", "<S-F9>", function() -- Conditional Breakpoint
				dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
			end, opts)
			vim.keymap.set("n", "<C-S-F9>", dap.clear_breakpoints, opts) -- Clear All Breakpoints

			-- === STEPPING ===
			vim.keymap.set("n", "<F10>", dap.step_over, opts) -- Step Over
			vim.keymap.set("n", "<F11>", dap.step_into, opts) -- Step Into
			vim.keymap.set("n", "<S-F11>", dap.step_out, opts) -- Step Out

			-- === VIEW CONTROLS ===
			vim.keymap.set("n", "<F8>", dapui.toggle, opts) -- Toggle Debug UI
			vim.keymap.set("n", "<S-F8>", function() -- Toggle REPL
				dap.repl.toggle()
			end, opts)

			-- === EVALUATION ===
			vim.keymap.set({ "n", "v" }, "<F12>", function() -- Evaluate Expression
				dapui.eval()
			end, opts)
			vim.keymap.set({ "n", "v" }, "<S-F12>", function() -- Add to Watches
				local expr = vim.fn.input("Watch expression: ")
				if expr ~= "" then
					require("dap.ui.widgets").hover(expr)
				end
			end, opts)

			-- === NAVIGATION ===
			vim.keymap.set("n", "<C-F10>", dap.up, opts) -- Up Stack Frame
			vim.keymap.set("n", "<C-F11>", dap.down, opts) -- Down Stack Frame

			-- ============================================
			-- SIGNOS VISUALES (estilo CLion)
			-- ============================================
			vim.fn.sign_define("DapBreakpoint", {
				text = "🔴",
				texthl = "DiagnosticError",
				linehl = "",
				numhl = "DiagnosticError",
			})
			vim.fn.sign_define("DapBreakpointCondition", {
				text = "🟡",
				texthl = "DiagnosticWarn",
				linehl = "",
				numhl = "DiagnosticWarn",
			})
			vim.fn.sign_define("DapLogPoint", {
				text = "💬",
				texthl = "DiagnosticInfo",
				linehl = "",
				numhl = "DiagnosticInfo",
			})
			vim.fn.sign_define("DapStopped", {
				text = "▶️",
				texthl = "DiagnosticOk",
				linehl = "Visual",
				numhl = "DiagnosticOk",
			})
			vim.fn.sign_define("DapBreakpointRejected", {
				text = "❌",
				texthl = "DiagnosticError",
				linehl = "",
				numhl = "",
			})

			-- ============================================
			-- COMANDOS PERSONALIZADOS
			-- ============================================
			vim.api.nvim_create_user_command("DapUIToggle", function()
				dapui.toggle()
			end, {})

			vim.api.nvim_create_user_command("DapClearBreakpoints", function()
				dap.clear_breakpoints()
				print("All breakpoints cleared")
			end, {})

			vim.api.nvim_create_user_command("DapShowBreakpoints", function()
				dapui.float_element("breakpoints", { enter = true })
			end, {})
		end,
	},
}
