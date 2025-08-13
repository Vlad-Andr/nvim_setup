-- Keymaps optimized for Go & Java development

local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Better up/down on wrapped lines
keymap({"n", "x"}, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
keymap({"n", "x"}, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

-- Better indenting
keymap("v", "<", "<gv")
keymap("v", ">", ">gv")

-- Move lines up/down
keymap("n", "<A-j>", "<cmd>m .+1<cr>==", opts)
keymap("n", "<A-k>", "<cmd>m .-2<cr>==", opts)
keymap("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", opts)
keymap("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", opts)
keymap("v", "<A-j>", ":m '>+1<cr>gv=gv", opts)
keymap("v", "<A-k>", ":m '<-2<cr>gv=gv", opts)

-- Better window navigation
keymap("n", "<C-h>", "<C-w>h", opts)
keymap("n", "<C-j>", "<C-w>j", opts)
keymap("n", "<C-k>", "<C-w>k", opts)
keymap("n", "<C-l>", "<C-w>l", opts)

-- Resize windows
keymap("n", "<C-Up>", ":resize +2<CR>", opts)
keymap("n", "<C-Down>", ":resize -2<CR>", opts)
keymap("n", "<C-Left>", ":vertical resize -2<CR>", opts)
keymap("n", "<C-Right>", ":vertical resize +2<CR>", opts)

-- Buffer navigation
keymap("n", "<S-l>", ":bnext<CR>", opts)
keymap("n", "<S-h>", ":bprevious<CR>", opts)

-- Clear search highlighting
keymap("n", "<leader>h", ":nohlsearch<CR>", opts)

-- Quick save and quit
keymap("n", "<leader>w", ":w<CR>", opts)
keymap("n", "<leader>q", ":q<CR>", opts)
keymap("n", "<leader>Q", ":qa!<CR>", opts)

-- Better copy/paste
keymap("x", "<leader>p", [["_dP]], opts)
keymap({"n", "v"}, "<leader>y", [["+y]], opts)
keymap("n", "<leader>Y", [["+Y]], opts)
keymap({"n", "v"}, "<leader>d", [["_d]], opts)

-- File operations
keymap("n", "<leader>fn", ":enew<CR>", opts)

-- Quick escape
keymap("i", "jk", "<ESC>", opts)

-- Disable arrow keys (force vim motions)
keymap("n", "<up>", "<nop>", opts)
keymap("n", "<down>", "<nop>", opts)
keymap("n", "<left>", "<nop>", opts)
keymap("n", "<right>", "<nop>", opts)

-- Stay in indent mode
keymap("v", "<", "<gv", opts)
keymap("v", ">", ">gv", opts)

-- Go specific keymaps (will be available when go.nvim loads)
keymap("n", "<leader>gr", ":GoRun<CR>", opts)
keymap("n", "<leader>gb", ":GoBuild<CR>", opts)
keymap("n", "<leader>gt", ":GoTest<CR>", opts)
keymap("n", "<leader>gtf", ":GoTestFunc<CR>", opts)
keymap("n", "<leader>gc", ":GoCoverage<CR>", opts)
keymap("n", "<leader>ge", ":GoIfErr<CR>", opts)
keymap("n", "<leader>gfs", ":GoFillStruct<CR>", opts)
keymap("n", "<leader>gat", ":GoAddTest<CR>", opts)

-- Java specific keymaps
keymap("n", "<leader>jo", ":JdtOrganizeImports<CR>", opts)
keymap("n", "<leader>jc", ":JdtCompile<CR>", opts)
keymap("n", "<leader>jr", ":JdtUpdateConfig<CR>", opts)

-- Add any additional keymaps here
-- local keymap = vim.keymap.set

-- -- Register picker function
-- local function register_picker()
--   local registers = {}
--   -- Helper function to clean and preview content
--   local function clean_preview(content)
--     if not content or content == "" then
--       return nil
--     end
--     -- Remove leading/trailing whitespace
--     content = vim.trim(content)
--     -- Skip if empty after trimming
--     if content == "" then
--       return nil
--     end
--     -- Replace newlines with spaces and limit length
--     local preview = content:gsub("\n", " "):gsub("%s+", " ")
--     return preview:sub(1, 60)
--   end

--   -- Get numbered registers (0-9) - only non-empty ones
--   local display_num = 1
--   for i = 0,9 do
--     local content = vim.fn.getreg(tostring(i))
--     local preview = clean_preview(content)
--     if preview then
--       table.insert(registers, {
--         reg = tostring(i),
--         content = content,
--         display = string.format('[%d] %s', display_num, preview),
--         type = "Recent " .. (i == 0 and "yank" or "delete"),
--         priority = i == 0 and 1 or 2,  -- Prioritize register 0
--         display_num = display_num
--       })
--       display_num = display_num + 1
--     end
--   end

--   -- Get useful special registers (skip empty ones)
--   local special = {
--     ['"'] = { desc = "Last delete/yank", priority = 3 },
--     ['+'] = { desc = "System clipboard", priority = 4 },
--     ['*'] = { desc = "Selection clipboard", priority = 5 },
--     ['/'] = { desc = "Last search", priority = 8 },
--     [':'] = { desc = "Last command", priority = 9 },
--     ['.'] = { desc = "Last inserted text", priority = 6 },
--     ['%'] = { desc = "Current filename", priority = 10 },
--     ['#'] = { desc = "Alternate filename", priority = 11 }
--   }

--   for reg, info in pairs(special) do
--     local content = vim.fn.getreg(reg)
--     local preview = clean_preview(content)
--     if preview then
--       table.insert(registers, {
--         reg = reg,
--         content = content,
--         display = string.format('[%d] %s', display_num, preview),
--         type = info.desc,
--         priority = info.priority,
--         display_num = display_num
--       })
--       display_num = display_num + 1
--     end
--   end

--   -- Get named registers (a-z) - only if they have meaningful content
--   for i = 97, 122 do
--     local reg = string.char(i)
--     local content = vim.fn.getreg(reg)
--     local preview = clean_preview(content)
--     if preview then
--       table.insert(registers, {
--         reg = reg,
--         content = content,
--         display = string.format('[%d] %s', display_num, preview),
--         type = "Named register",
--         priority = 12,
--         display_num = display_num
--       })
--       display_num = display_num + 1
--     end
--   end

--   if #registers == 0 then
--     vim.notify("No registers with meaningful content found", vim.log.levels.INFO)
--     return
--   end

--   -- Sort by display_num (sequential order)
--   table.sort(registers, function(a, b)
--     return a.display_num < b.display_num
--   end)

--   local items = {}
--   for _, entry in ipairs(registers) do
--     table.insert(items, entry.display)
--   end

--   vim.ui.select(items, {
--     prompt = "Select register to paste:",
--     format_item = function(item)
--       return item
--     end,
--   }, function(choice, idx)
--     if choice and idx then
--       local selected = registers[idx]
--       vim.fn.setreg('"', selected.content)
--       vim.cmd("normal! p")
--       vim.notify(string.format("Pasted from register %s", selected.reg), vim.log.levels.INFO)
--     end
--   end)
-- end

-- -- Add keymap for the picker
-- keymap("n", "<leader>yp", register_picker, { desc = "Register Picker" })


local keymap = vim.keymap.set

-- Copy history storage (persists during session)
local copy_history = {}
local max_history = 10

-- Function to add to copy history
local function add_to_history(content)
  if not content or content == "" or vim.trim(content) == "" then
    return
  end

  -- Remove if already exists (to avoid duplicates)
  for i = #copy_history, 1, -1 do
    if copy_history[i] == content then
      table.remove(copy_history, i)
      break
    end
  end

  -- Add to front
  table.insert(copy_history, 1, content)

  -- Keep only max_history items
  if #copy_history > max_history then
    copy_history[max_history + 1] = nil
  end
end

-- Hook into yank events to track copies
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    local content = vim.fn.getreg('0')  -- Get the yanked content
    add_to_history(content)
  end,
})

-- Register picker function
local function register_picker()
  -- Also check current register 0 in case we missed something
  local current_yank = vim.fn.getreg('0')
  if current_yank and vim.trim(current_yank) ~= "" then
    add_to_history(current_yank)
  end

  if #copy_history == 0 then
    vim.notify("No copy history found", vim.log.levels.INFO)
    return
  end

  local items = {}
  for i, content in ipairs(copy_history) do
    local preview = content:gsub("\n", " "):gsub("%s+", " ")
    preview = preview:sub(1, 60)
    table.insert(items, string.format('[%d] %s', i, preview))
  end

  vim.ui.select(items, {
    prompt = "Select item to copy:",
  }, function(choice, idx)
    if choice and idx then
      local selected_content = copy_history[idx]

      -- Copy selected content to system clipboard
      vim.fn.setreg('+', selected_content)
      vim.fn.setreg('*', selected_content)

      -- Also put in unnamed register for local pasting
      vim.fn.setreg('"', selected_content)

      vim.notify(string.format("Copied to clipboard: %s", selected_content:sub(1, 30) .. "..."), vim.log.levels.INFO)
    end
  end)
end

-- Add keymap for the picker
keymap("n", "<leader>yp", register_picker, { desc = "Copy History Picker" })

-- Theme switcher function
local themes = {
  "catppuccin",
  "NeoSolarized",
  "tokyonight",
  "onedark",
  "github_dark",
  "fluoromachine",
  "poimandres",
}

local current_theme_index = 1

local function next_theme()
  current_theme_index = current_theme_index + 1
  if current_theme_index > #themes then
    current_theme_index = 1
  end
  vim.cmd.colorscheme(themes[current_theme_index])
  vim.notify("Theme: " .. themes[current_theme_index], vim.log.levels.INFO)
end

-- Add theme switcher keymap
vim.keymap.set("n", "<leader>tn", next_theme, { desc = "Next Theme" })

-- Quick file creation for different languages
keymap("n", "<leader>ng", ":enew | setfiletype go<CR>", { desc = "New Go file" })
keymap("n", "<leader>nl", ":enew | setfiletype lua<CR>", { desc = "New Lua file" })

-- Quick run commands (F5 is handled by code-runner plugin)
keymap("n", "<leader>rg", ":w<CR>:!go run %<CR>", { desc = "Run Go file (direct)" })

-- Enhanced terminal workflows
keymap("n", "<leader>tb", ":ToggleTerm direction=horizontal size=15<CR>", { desc = "Terminal bottom" })
keymap("n", "<leader>tv", ":ToggleTerm direction=vertical size=80<CR>", { desc = "Terminal right" })
keymap("n", "<leader>tf", ":ToggleTerm direction=float<CR>", { desc = "Terminal float" })

-- Learning helpers
keymap("n", "<leader>?", ":help ", { desc = "Search Neovim help" })
keymap("n", "<leader>hk", ":Telescope keymaps<CR>", { desc = "Show all keymaps" })
keymap("n", "<leader>hc", ":Telescope commands<CR>", { desc = "Show all commands" })
