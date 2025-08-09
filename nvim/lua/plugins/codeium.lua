return {
    "Exafunction/codeium.vim",
    event = "BufEnter",
    config = function()
      vim.g.codeium_disable_bindings = 1
      vim.g.codeium_enabled = true
      vim.g.codeium_manual = false

      -- Smart accept with formatting
      local function smart_accept_and_format()
        local suggestion = vim.fn['codeium#Accept']()

        vim.defer_fn(function()
          local bufnr = vim.api.nvim_get_current_buf()

          vim.lsp.buf.format({
            bufnr = bufnr,
            filter = function(client)
              return client.supports_method("textDocument/formatting")
            end
          })
        end, 50)

        return suggestion
      end

      -- Codeium keybindings
      vim.keymap.set('i', '<C-y>', function()
        return smart_accept_and_format()
      end, { expr = true, silent = true, desc = "Accept Codeium suggestion" })

      vim.keymap.set('i', '<C-,>', function()
        return vim.fn['codeium#CycleCompletions'](1)
      end, { expr = true, silent = true, desc = "Next Codeium suggestion" })

      vim.keymap.set('i', '<C-.>', function()
        return vim.fn['codeium#CycleCompletions'](-1)
      end, { expr = true, silent = true, desc = "Previous Codeium suggestion" })

      vim.keymap.set('i', '<C-x>', function()
        return vim.fn['codeium#Clear']()
      end, { expr = true, silent = true, desc = "Clear Codeium suggestion" })

      -- Leader commands for Codeium control
      vim.keymap.set('n', '<leader>ct', function()
        if vim.g.codeium_enabled then
          vim.g.codeium_enabled = false
          vim.notify("Codeium Disabled", vim.log.levels.WARN)
        else
          vim.g.codeium_enabled = true
          vim.notify("Codeium Enabled", vim.log.levels.INFO)
        end
      end, { noremap = true, silent = true, desc = "Toggle Codeium" })

      vim.keymap.set('n', '<leader>cs', function()
        local status = vim.fn['codeium#GetStatusString']()
        vim.notify("Codeium Status: " .. status, vim.log.levels.INFO)
      end, { noremap = true, silent = true, desc = "Codeium Status" })
    end,
  }

