-- LSP configuration for Go and Java (FIXED)

return {
  -- Mason for managing LSP servers
  {
    "williamboman/mason.nvim",
    cmd = "Mason",  -- Fixed: Capital M
    keys = { { "<leader>cm", "<cmd>Mason<cr>", desc = "Mason" } },  -- Fixed: Capital M
    opts = {},
    config = function()
      require("mason").setup({
        ui = {
          border = "rounded"
        }
      })
    end,
  },

  -- LSP Configuration
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },  -- Fixed: Capital letters
    dependencies = {
      "mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
      "folke/neodev.nvim",
    },
    config = function()
      local lspconfig = require("lspconfig")
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- Configure diagnostics
      vim.diagnostic.config({
        underline = true,
        update_in_insert = false,
        virtual_text = {
          spacing = 4,
          source = "if_many",
          prefix = "●",
        },
        severity_sort = true,
        signs = true,
        float = {
          focusable = false,
          style = "minimal",
          border = "rounded",
          source = "always",
          header = "",
          prefix = "",
        },
      })

      -- LSP keymaps
      vim.api.nvim_create_autocmd("LspAttach", {  -- Fixed: Capital L
        callback = function(args)
          local buffer = args.buf
          local client = vim.lsp.get_client_by_id(args.data.client_id)

          local function map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = buffer, desc = desc })
          end

          map("n", "gd", vim.lsp.buf.definition, "Go to Definition")
          map("n", "gr", vim.lsp.buf.references, "References")
          map("n", "gI", vim.lsp.buf.implementation, "Go to Implementation")  -- Fixed: gI instead of gi
          map("n", "gy", vim.lsp.buf.type_definition, "Go to Type Definition")
          map("n", "gD", vim.lsp.buf.declaration, "Go to Declaration")  -- Fixed: gD instead of gd (duplicate)
          map("n", "K", vim.lsp.buf.hover, "Hover")  -- Fixed: Capital K
          map("n", "gK", vim.lsp.buf.signature_help, "Signature Help")
          map("i", "<c-k>", vim.lsp.buf.signature_help, "Signature Help")
          map("n", "<leader>ca", vim.lsp.buf.code_action, "Code Action")
          map("n", "<leader>cr", vim.lsp.buf.rename, "Rename")
          map("n", "<leader>cf", function() vim.lsp.buf.format({ async = true }) end, "Format")

          -- Diagnostics
          map("n", "<leader>cd", vim.diagnostic.open_float, "Line Diagnostics")
          map("n", "]d", vim.diagnostic.goto_next, "Next Diagnostic")
          map("n", "[d", vim.diagnostic.goto_prev, "Prev Diagnostic")
          map("n", "]e", function() vim.diagnostic.goto_next({ severity = vim.diagnostic.severity.ERROR }) end, "Next Error")
          map("n", "[e", function() vim.diagnostic.goto_prev({ severity = vim.diagnostic.severity.ERROR }) end, "Prev Error")
        end,
      })

      -- Setup servers
      local servers = {
gopls = {
  settings = {
    gopls = {
      -- Core formatting
      gofumpt = true,

      -- Essential features
      usePlaceholders = true,
      completeUnimported = true,
      staticcheck = true,
      semanticTokens = true,

      -- Basic hints (most stable)
      hints = {
        assignVariableTypes = true,
        compositeLiteralFields = true,
        constantValues = true,
        parameterNames = true,
      },

      -- Essential analyzers (unlikely to change)
      analyses = {
        nilness = true,
        unusedparams = true,
        unusedwrite = true,
      },

      -- Directory filters
      directoryFilters = { "-.git", "-.vscode", "-.idea", "-node_modules" },
    },
  },
},
        lua_ls = {
          settings = {
            Lua = {
              runtime = {
                version = 'LuaJIT',
              },
              diagnostics = {
                globals = {
                  'vim',
                  'use',
                },
              },
              workspace = {
                library = vim.api.nvim_get_runtime_file("", true),
                checkThirdParty = false,
              },
              telemetry = {
                enable = false,
              },
              completion = {
                callSnippet = "Replace",
              },
              hint = {
                enable = true,
              },
            },
          },
        },
      }  -- Fixed: Missing closing brace

      -- Setup each server
      for server, config in pairs(servers) do
        config.capabilities = capabilities
        lspconfig[server].setup(config)
      end

      -- Setup mason-lspconfig
      require("mason-lspconfig").setup({
        ensure_installed = vim.tbl_keys(servers),
        handlers = {
          function(server_name)
            local server = servers[server_name] or {}
            server.capabilities = capabilities
            lspconfig[server_name].setup(server)
          end,
        },
      })
    end,
  },

  -- Java LSP
  {
    "mfussenegger/nvim-jdtls",
    ft = "java",
    config = function()
      local jdtls = require("jdtls")
      local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
      local workspace_dir = vim.fn.stdpath("data") .. "/site/java/workspace-root/" .. project_name

      local config = {
        cmd = {
          "java",
          "-Declipse.application=org.eclipse.jdt.ls.core.id1",  -- Fixed: Capital D
          "-Dosgi.bundles.defaultStartLevel=4",  -- Fixed: Capital D
          "-Declipse.product=org.eclipse.jdt.ls.core.product",  -- Fixed: Capital D
          "-Dlog.protocol=true",  -- Fixed: Capital D
          "-Dlog.level=ALL",  -- Fixed: Capital D and ALL
          "-Xms1g",
          "--add-modules=ALL-SYSTEM",  -- Fixed: Capital letters
          "--add-opens", "java.base/java.util=ALL-UNNAMED",  -- Fixed: Capital letters
          "--add-opens", "java.base/java.lang=ALL-UNNAMED",  -- Fixed: Capital letters
          "-jar", vim.fn.glob(vim.fn.stdpath("data") .. "/mason/packages/jdtls/plugins/org.eclipse.equinox.launcher_*.jar"),
          "-configuration", vim.fn.stdpath("data") .. "/mason/packages/jdtls/config_linux",
          "-data", workspace_dir,
        },
        root_dir = require("jdtls.setup").find_root({ ".git", "mvnw", "gradlew", "pom.xml", "build.gradle" }),
        settings = {
          java = {
            eclipse = {
              downloadSources = true,  -- Fixed: camelCase
            },
            configuration = {
              updateBuildConfiguration = "interactive",  -- Fixed: camelCase
            },
            maven = {
              downloadSources = true,  -- Fixed: camelCase
            },
            implementationsCodeLens = {  -- Fixed: camelCase
              enabled = true,
            },
            referencesCodeLens = {  -- Fixed: camelCase
              enabled = true,
            },
            references = {
              includeDecompiledSources = true,  -- Fixed: camelCase
            },
            format = {
              enabled = true,
            },
          },
          signatureHelp = { enabled = true },  -- Fixed: camelCase
          completion = {
            favoriteStaticMembers = {  -- Fixed: camelCase
              "org.hamcrest.MatcherAssert.assertThat",  -- Fixed: proper casing
              "org.hamcrest.Matchers.*",
              "org.hamcrest.CoreMatchers.*",
              "org.junit.jupiter.api.Assertions.*",
              "java.util.Objects.requireNonNull",
              "java.util.Objects.requireNonNullElse",
              "org.mockito.Mockito.*",
            },
          },
          contentProvider = { preferred = "fernflower" },  -- Fixed: camelCase
          extendedClientCapabilities = jdtls.extendedClientCapabilities,  -- Fixed: camelCase
          sources = {
            organizeImports = {  -- Fixed: camelCase
              starThreshold = 9999,  -- Fixed: camelCase
              staticStarThreshold = 9999,  -- Fixed: camelCase
            },
          },
          codeGeneration = {  -- Fixed: camelCase
            toString = {  -- Fixed: camelCase
              template = "${object.className}{${member.name()}=${member.value}, ${otherMembers}}",  -- Fixed: camelCase
            },
            useBlocks = true,  -- Fixed: camelCase
          },
        },
        init_options = {
          bundles = {},
        },
      }
      jdtls.start_or_attach(config)
    end,
  },

  -- Neodev for better Lua development
  {
    "folke/neodev.nvim",
    opts = {
      library = {
        enabled = true,
        runtime = true,
        types = true,
        plugins = true,
      },
      setup_jsonls = true,
      lspconfig = true,
      pathStrict = true,
    },
    config = function(_, opts)
      require("neodev").setup(opts)
    end,
  },
}
