## ✨ Features

### Core Features
- 🚀 **Lazy.nvim** - Modern plugin manager with lazy loading for fast startup
- 🎨 **Catppuccin** - Beautiful colorscheme with excellent language support
- 📁 **File Explorer** - nvim-tree with Git integration
- 🔍 **Fuzzy Finding** - Telescope with fzf-native for blazing fast search
- 🌲 **Treesitter** - Advanced syntax highlighting and text objects
- 💬 **LSP** - Full language server support with Mason
- 🔧 **Auto-completion** - nvim-cmp with intelligent suggestions
- 🐛 **Debugging** - DAP integration for both Go and Java
- 🎯 **Session Management** - Automatic session persistence
- 📊 **Diagnostics** - Trouble.nvim for better error handling

### Go Development
- **gopls** - Official Go language server with advanced features
- **go.nvim** - Enhanced Go tooling and commands
- **vim-go** - Additional Go syntax highlighting
- **dap-go** - Go debugging support
- Auto-formatting with goimports
- Test coverage visualization
- Code generation helpers (struct filling, error handling)
- Advanced refactoring support

### Java Development
- **nvim-jdtls** - Eclipse JDT Language Server
- **google-java-format** - Code formatting
- Maven/Gradle project support
- Advanced refactoring capabilities
- Integrated testing support
- Code lens support
- Import organization

## 📦 Installation

### Prerequisites
- Neovim >= 0.9.0
- Git
- A Nerd Font (for icons)
- Node.js (for some LSP servers)
- Go (for Go development)
- Java 17+ (for Java development)

### Quick Setup

# Run the installer
chmod +x install.sh
./install.sh
```

**Option 2: Manual installation**
```bash
# Backup existing config
mv ~/.config/nvim ~/.config/nvim.backup

# Copy configuration
cp -r newNeoVim ~/.config/nvim

# Start Neovim
nvim
```

### Post-Installation Steps

1. **Start Neovim** - Plugins will install automatically
2. **Install language servers**: `:Mason`
3. **Install Go tools**:
   ```bash
   go install golang.org/x/tools/cmd/gopls@latest
   go install golang.org/x/tools/cmd/goimports@latest
   go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest
   ```
4. **Verify installation**: `:checkhealth`

## 🎯 Key Mappings

### General
| Key | Description |
|-----|-------------|
| `<Space>` | Leader key |
| `<leader>e` | Toggle file explorer |
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Find buffers |
| `<leader>fr` | Recent files |
| `<C-\>` | Toggle terminal |
| `jk` | Exit insert mode |
| `<leader>w` | Save file |
| `<leader>q` | Quit |

### Navigation
| Key | Description |
|-----|-------------|
| `<C-h/j/k/l>` | Window navigation |
| `<S-h/l>` | Buffer navigation |
| `<A-j/k>` | Move lines up/down |
| `]b` / `[b` | Next/previous buffer |
| `]d` / `[d` | Next/previous diagnostic |

### LSP
| Key | Description |
|-----|-------------|
| `gd` | Go to definition |
| `gr` | Go to references |
| `gI` | Go to implementation |
| `K` | Hover documentation |
| `<leader>ca` | Code actions |
| `<leader>cr` | Rename symbol |
| `<leader>cf` | Format code |
| `<leader>cd` | Show line diagnostics |

### Go Specific
| Key | Description |
|-----|-------------|
| `<leader>gr` | Run Go file |
| `<leader>gb` | Build Go project |
| `<leader>gt` | Run Go tests |
| `<leader>gtf` | Test current function |
| `<leader>gc` | Show test coverage |
| `<leader>ge` | Add if err != nil |
| `<leader>gfs` | Fill struct |
| `<leader>gat` | Add test for function |

### Java Specific
| Key | Description |
|-----|-------------|
| `<leader>jo` | Organize imports |
| `<leader>jc` | Compile project |
| `<leader>jr` | Update config |

### Debugging
| Key | Description |
|-----|-------------|
| `<leader>db` | Toggle breakpoint |
| `<leader>dc` | Continue |
| `<leader>di` | Step into |
| `<leader>do` | Step out |
| `<leader>dO` | Step over |
| `<leader>du` | Toggle debug UI |
| `<leader>dr` | Toggle REPL |

### Git
| Key | Description |
|-----|-------------|
| `]h` / `[h` | Next/previous hunk |
| `<leader>ghs` | Stage hunk |
| `<leader>ghr` | Reset hunk |
| `<leader>ghp` | Preview hunk |
| `<leader>ghb` | Blame line |

## 🔧 Configuration Structure

```
newNeoVim/
├── init.lua                    # Main entry point
├── install.sh                  # Installation script
├── README.md                   # This file
└── lua/
    ├── config/
    │   ├── autocmds.lua       # Auto commands
    │   ├── keymaps.lua        # Key mappings
    │   └── options.lua        # Neovim options
    └── plugins/
        ├── colorscheme.lua    # Color themes
        ├── completion.lua     # Auto-completion
        ├── core.lua          # Essential plugins
        ├── debug.lua         # Debugging setup
        ├── extras.lua        # Additional utilities
        ├── formatting.lua    # Code formatting
        ├── go.lua           # Go development
        ├── lsp.lua          # Language servers
        └── treesitter.lua   # Syntax highlighting
```

## 🚀 Performance

This configuration is optimized for speed:
- **Lazy loading** - Plugins load only when needed
- **Disabled unused plugins** - Removes unnecessary Neovim defaults
- **Efficient LSP setup** - Only loads language servers for relevant files
- **Fast startup** - Typically < 50ms startup time

## 🛠️ Customization

### Adding New Languages

1. **Add LSP server** to `lua/plugins/lsp.lua`:
```lua
servers = {
  rust_analyzer = {}, -- Add your language server
  -- ... existing servers
}
```

2. **Add Treesitter parser** to `lua/plugins/treesitter.lua`:
```lua
ensure_installed = {
  "rust", -- Add your language
  -- ... existing languages
}
```

3. **Add formatter** to `lua/plugins/formatting.lua`:
```lua
formatters_by_ft = {
  rust = { "rustfmt" }, -- Add your formatter
  -- ... existing formatters
}
```

### Changing Colorscheme

Edit `lua/plugins/colorscheme.lua`:
```lua
vim.cmd.colorscheme("tokyonight") -- or rose-pine
```

### Adding Custom Keymaps

Add to `lua/config/keymaps.lua`:
```lua
keymap("n", "<leader>custom", ":YourCommand<CR>", { desc = "Your Description" })
```

## 📋 Language-Specific Setup

### Go Development
```bash
# Install Go tools
go install golang.org/x/tools/cmd/gopls@latest
go install golang.org/x/tools/cmd/goimports@latest
go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest
go install github.com/go-delve/delve/cmd/dlv@latest
```

### Java Development
```bash
# Install Java 17+ (required for optimal LSP support)
# Maven/Gradle will be detected automatically
# LSP server (jdtls) installs via Mason
```

## 🐛 Troubleshooting

### Common Issues

**LSP not working:**
1. Run `:checkhealth` to diagnose issues
2. Ensure language servers are installed: `:Mason`
3. Check file type detection: `:set filetype?`
4. Restart Neovim after installing new servers

**Slow startup:**
1. Profile plugins: `:Lazy profile`
2. Check for problematic plugins
3. Ensure SSD storage for better I/O

**Go tools not found:**
1. Verify Go is in PATH: `which go`
2. Install required tools (see Go setup above)
3. Restart Neovim

**Java LSP not starting:**
1. Ensure Java 17+ is installed: `java -version`
2. Check for `pom.xml` or `build.gradle` in project root
3. Wait for initial project indexing
4. Check `:LspInfo` for server status

**Plugins not loading:**
1. Run `:Lazy sync` to update plugins
2. Check `:Lazy health` for issues
3. Clear plugin cache: `rm -rf ~/.local/share/nvim`

## 📈 What's Included

### Essential Plugins
- **lazy.nvim** - Modern plugin manager
- **telescope.nvim** - Fuzzy finder
- **nvim-tree.lua** - File explorer
- **lualine.nvim** - Status line
- **bufferline.nvim** - Buffer tabs
- **which-key.nvim** - Keybinding help

### Development Tools
- **nvim-lspconfig** - LSP configuration
- **mason.nvim** - LSP/tool installer
- **nvim-cmp** - Autocompletion
- **nvim-treesitter** - Syntax highlighting
- **conform.nvim** - Code formatting
- **nvim-lint** - Linting

### Language Support
- **go.nvim** - Enhanced Go support
- **nvim-jdtls** - Java language server
- **nvim-dap** - Debug adapter protocol
- **gitsigns.nvim** - Git integration

### Quality of Life
- **alpha-nvim** - Start screen
- **persistence.nvim** - Session management
- **trouble.nvim** - Better diagnostics
- **todo-comments.nvim** - TODO highlighting
- **indent-blankline.nvim** - Indent guides

## 🤝 Contributing

Contributions are welcome! Please:
- Report bugs via issues
- Suggest improvements
- Submit pull requests
- Share your customizations

## 📝 License

MIT License - Feel free to use and modify as needed.

## 🙏 Credits

Built with love using amazing plugins from the Neovim community:
- [lazy.nvim](https://github.com/folke/lazy.nvim)
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)
- [go.nvim](https://github.com/ray-x/go.nvim)
- [nvim-jdtls](https://github.com/mfussenegger/nvim-jdtls)
- And many more!

---

**🎉 Ready to code efficiently in Go and Java! Happy coding! 🚀**
