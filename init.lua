-------------------------------------------------------------------------------
-- Options
-------------------------------------------------------------------------------
vim.opt.number = true
vim.opt.cursorline = true
vim.opt.smartindent = true
vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.backspace = "indent,eol,start"
vim.opt.laststatus = 2
vim.opt.cmdheight = 2
vim.opt.numberwidth = 3
vim.opt.signcolumn = "yes:1"
vim.opt.clipboard = "unnamedplus"
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.g.mapleader = ","

vim.opt.scrolloff = 3

vim.opt.showmatch = true
vim.opt.matchtime = 5
vim.opt.visualbell = false
vim.opt.errorbells = false

vim.opt.colorcolumn = "100"

-------------------------------------------------------------------------------
-------------------------------------------------------------------------------
-- Debug
-------------------------------------------------------------------------------
-- vim.lsp.set_log_level("debug")

-------------------------------------------------------------------------------
-- Keymap
-------------------------------------------------------------------------------
-- Tab/Shift+tab to indent/dedent
-- vim.keymap.set("v", "<Tab>", ">gv")
-- vim.keymap.set("n", "<Tab>", "v><C-\\><C-N>")
-- vim.keymap.set("v", "<S-Tab>", "<gv")
-- vim.keymap.set("n", "<S-Tab>", "v<<C-\\><C-N>")
-- vim.keymap.set("i", "<S-Tab>", "<C-\\><C-N>v<<C-\\><C-N>^i")

vim.keymap.set("n", "<leader>ng", ":Neogit<CR>")

vim.keymap.set("n", "<leader>cc", ":cclose<CR>")

vim.keymap.set("n", "<leader>csv", ":CsvViewToggle<CR>")
-------------------------------------------------------------------------------
-- Set node version path
-------------------------------------------------------------------------------
local home_dir = os.getenv("HOME")
local node_bin = "/.nvm/versions/node/v18.12.1/bin"
-- vim.g.node_host_prog = home_dir .. node_bin .. "/node"
-- For mason.nvim:
vim.cmd("let $PATH = '" .. home_dir .. node_bin .. ":' . $PATH")

-------------------------------------------------------------------------------
-- Bootstrap Package Manager
-------------------------------------------------------------------------------
require("config.lazy")
-- Plugin loading is initiated in the above file

-------------------------------------------------------------------------------
-- Set color scheme
-------------------------------------------------------------------------------
-- vim.cmd.colorscheme("gruvbox-material")
-- vim.cmd.colorscheme("kanagawa")
vim.cmd.colorscheme("gruvbox")

-------------------------------------------------------------------------------
-- Disable unneeded providers
-------------------------------------------------------------------------------
vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0
