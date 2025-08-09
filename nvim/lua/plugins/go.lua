-- Go development plugins

return {
  -- Enhanced Go support
  {
    "ray-x/go.nvim",
    dependencies = {
      "ray-x/guihua.lua",
      "neovim/nvim-lspconfig",
      "nvim-treesitter/nvim-treesitter",
    },
    config = function()
      require("go").setup({
        -- Go test coverage
        coverage = {
          sign = "▎",
          sign_covered = "▎",
        },
        -- Auto format and import on save
        gofmt = 'gopls',
        goimport = 'gopls',
        -- LSP settings
        lsp_cfg = false, -- we handle this in lsp.lua
        lsp_gofumpt = true,
        lsp_on_attach = nil,
        lsp_keymaps = false,
        -- Icons
        icons = {
          breakpoint = '🔴',
          currentpos = '▶️',
        },
        -- Trouble integration
        trouble = true,
        luasnip = true,
        -- Test settings
        run_in_floaterm = true,
        test_runner = 'go',
        -- Build settings
        build_tags = '',
        -- Debugging
        dap_debug = true,
        dap_debug_keymap = true,
        dap_debug_gui = true,
        dap_debug_vt = true,
      })
    end,
    event = {"CmdlineEnter"},
    ft = {"go", 'gomod'},
    build = ':lua require("go.install").update_all_sync()'
  },

  -- Go debugging
  {
    "leoluz/nvim-dap-go",
    ft = "go",
    dependencies = "mfussenegger/nvim-dap",
    config = function(_, opts)
      require("dap-go").setup(opts)
    end
  },

  -- Additional Go tools
  {
    "fatih/vim-go",
    ft = "go",
    build = ":GoUpdateBinaries",
    config = function()
      -- Disable vim-go LSP (we use gopls)
      vim.g.go_gopls_enabled = 0
      vim.g.go_code_completion_enabled = 0
      vim.g.go_def_mapping_enabled = 0
      vim.g.go_doc_keywordprg_enabled = 0
      
      -- Enable syntax highlighting
      vim.g.go_highlight_types = 1
      vim.g.go_highlight_fields = 1
      vim.g.go_highlight_functions = 1
      vim.g.go_highlight_function_calls = 1
      vim.g.go_highlight_operators = 1
      vim.g.go_highlight_extra_types = 1
      vim.g.go_highlight_build_constraints = 1
      vim.g.go_highlight_generate_tags = 1
      
      -- Auto format on save
      vim.g.go_fmt_autosave = 1
      vim.g.go_fmt_command = "goimports"
      
      -- Use quickfix for errors
      vim.g.go_list_type = "quickfix"
    end,
  },
}
