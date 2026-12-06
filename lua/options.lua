local opt = vim.opt
-- TODO: Switch to vim.o

opt.cmdheight = 0
opt.confirm = true
opt.expandtab = true
opt.fillchars = { eob = " ", foldopen = "", foldclose = "", fold = " ", foldsep = " " }
opt.foldlevel = 99
opt.foldtext = ""
opt.ignorecase = true
opt.laststatus = 3
opt.mouse = "a"
opt.number = true
opt.relativenumber = true
opt.ruler = false
opt.scrolloff = 4
opt.sessionoptions = { "blank", "buffers", "curdir", "folds", "globals", "help", "tabpages", "terminal", "winsize" }
opt.shiftwidth = 4
opt.showmode = false
opt.signcolumn = "yes:1"
opt.smartcase = true
opt.smartindent = true
opt.softtabstop = 4
opt.splitbelow = true
opt.splitright = true
opt.tabstop = 4
opt.termguicolors = true
opt.timeoutlen = 100
-- Set to zero to prevent swapping lines when pressing esc + (hjkl)
opt.ttimeoutlen = 0

-- Enables spell checker for both english and portuguese
vim.opt.spell = true
vim.opt.spelllang = { "en_us", "pt_br" }

-- Over SSH, copy to the local machine's clipboard through the terminal (OSC 52)
if vim.env.SSH_TTY then
    local osc52 = require "vim.ui.clipboard.osc52"
    vim.g.clipboard = {
        name = "OSC 52",
        copy = { ["+"] = osc52.copy "+", ["*"] = osc52.copy "*" },
        paste = { ["+"] = osc52.paste "+", ["*"] = osc52.paste "*" },
    }
end

-- set cursor to default when leaving neovim
vim.api.nvim_create_autocmd("VimLeave", {
    command = "set guicursor=a:ver25",
})
