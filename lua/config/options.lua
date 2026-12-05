-- vim.g.loaded_netrw = 0
-- vim.g.loaded_netrwPlugin = 0
-- vim.cmd("let g:netrw_liststyle = 3")
vim.cmd("let g:netrw_banner = 0 ")
vim.opt.confirm = true
vim.opt.spelllang = { "en_us" }

-- CURSOR
vim.opt.guicursor = "n-v-c:block-blinkwait700-blinkoff400-blinkon250,i-ci-ve:ver25-blinkwait700-blinkoff400-blinkon250"
vim.opt.smoothscroll = false
vim.opt.cursorline = true
vim.opt.timeoutlen = 900
vim.opt.virtualedit = "block"

vim.opt.laststatus = 3

-- NÚMEROS
vim.opt.nu = true
vim.opt.relativenumber = true

-- INDENTACIÓN
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true

-- LÍNEAS Y WRAPPING
vim.opt.wrap = false

-- ARCHIVOS Y BACKUPS
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true
vim.opt.fileencoding = "utf-8"

-- BÚSQUEDA
vim.opt.incsearch = true
vim.opt.inccommand = "split"
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.grepprg = "rg --vimgrep"
vim.opt.grepformat = "%f:%l:%c:%m"

-- UI Y COLORES
vim.opt.termguicolors = true
vim.opt.background = "dark"
vim.opt.signcolumn = "yes"
vim.opt.pumheight = 10 -- NUEVO: altura del popup menu
vim.opt.cmdheight = 1 -- NUEVO
vim.opt.showmode = false -- NUEVO: no mostrar -- INSERT --
vim.opt.conceallevel = 0 -- NUEVO: para ver `` en markdown
vim.opt.showcmd = true
vim.opt.showcmdloc = "statusline" -- o "last"
vim.opt.pumblend = 0
vim.opt.winblend = 0
vim.opt.title = true -- título de ventana = nombre de archivo
vim.opt.list = true -- mostrar caracteres invisibles
vim.opt.listchars = { tab = "- ", trail = "·", nbsp = "␣" }

-- SCROLLING
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8 -- NUEVO: scroll horizontal

-- FOLDING
vim.o.foldenable = true
vim.o.foldmethod = "manual"
vim.o.foldlevel = 99
vim.o.foldcolumn = "0"

-- BACKSPACE
vim.opt.backspace = { "start", "eol", "indent" }

-- SPLIT WINDOWS
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.fillchars = { eob = " " }
vim.opt.equalalways = false -- no auto-igualar tamaño de splits

-- MISC
vim.opt.isfname:append("@-@")
vim.opt.updatetime = 500
vim.opt.clipboard:append("unnamedplus")
vim.opt.mouse = "a"
vim.g.editorconfig = true

-- Configuración específica para archivos ERB
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "eruby", "erb" },
	callback = function()
		-- Indentación
		vim.opt_local.shiftwidth = 2
		vim.opt_local.tabstop = 2
		vim.opt_local.softtabstop = 2
		vim.opt_local.expandtab = true
		vim.opt_local.colorcolumn = "120"

		-- Habilitar auto-pairs para ERB tags
		vim.opt_local.matchpairs:append("<:>")
	end,
})

-- Auto-detectar archivos .html.erb como eruby
vim.filetype.add({
	extension = {
		erb = "eruby",
	},
	pattern = {
		[".*%.html%.erb"] = "eruby",
		[".*%.html%.haml"] = "haml",
		[".*%.html%.slim"] = "slim",
	},
})
vim.diagnostic.config({
    virtual_text = false,
    virtual_lines = false,
    float = {
        border = "rounded",
        source = true,  -- muestra de qué linter viene
    },
    signs = true,
    underline = true,
})

-- Muestra automáticamente al quedarte quieta en una línea
vim.api.nvim_create_autocmd("CursorHold", {
    callback = function()
        vim.diagnostic.open_float(nil, { focus = false })
    end,
})
