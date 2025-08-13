-- Core Neovim options optimized for Go & Java development

local opt = vim.opt

-- General
opt.mouse = "a"                         -- Enable mouse support
opt.clipboard = "unnamedplus"           -- Use system clipboard
opt.undofile = true                     -- Persistent undo
opt.backup = false                      -- No backup files
opt.writebackup = false                 -- No backup while editing
opt.swapfile = false                    -- No swap files

-- UI
opt.number = true                       -- Show line numbers
opt.relativenumber = true               -- Relative line numbers
opt.signcolumn = "yes"                  -- Always show sign column
opt.cursorline = true                   -- Highlight current line
opt.wrap = false                        -- Don't wrap lines
opt.scrolloff = 8                       -- Keep 8 lines above/below cursor
opt.sidescrolloff = 8                   -- Keep 8 columns left/right
opt.colorcolumn = "100"                 -- Show column at 100 chars
opt.list = true                         -- Show whitespace
opt.listchars = { tab = "→ ", trail = "·", nbsp = "␣" }
opt.fillchars = { eob = " " }           -- Remove ~ from end of buffer

-- Search
opt.ignorecase = true                   -- Case insensitive search
opt.smartcase = true                    -- Case sensitive if uppercase used
opt.hlsearch = false                    -- Don't highlight search results
opt.incsearch = true                    -- Incremental search

-- Indentation
opt.tabstop = 4                         -- Tab width
opt.shiftwidth = 4                      -- Indent width
opt.expandtab = true                    -- Use spaces instead of tabs
opt.smartindent = true                  -- Smart auto-indenting
opt.breakindent = true                  -- Wrap lines with indent

-- Performance
opt.updatetime = 250                    -- Faster completion
opt.timeoutlen = 300                    -- Faster key sequences
opt.lazyredraw = false                  -- Don't redraw while executing macros

-- Window splits
opt.splitright = true                   -- Split windows to the right
opt.splitbelow = true                   -- Split windows below

-- Completion
opt.completeopt = "menu,menuone,noselect"
opt.pumheight = 10                      -- Popup menu height

-- Go specific
vim.g.go_fmt_command = "goimports"
vim.g.go_auto_type_info = 1

-- Java specific
vim.g.java_highlight_all = 1
vim.g.java_highlight_functions = 1

-- Startup action
vim.api.nvim_create_autocmd("VimEnter", {
   callback = function()
     if vim.fn.argc() == 0 then
       vim.cmd("NvimTreeOpen")
     end
   end,
 })
