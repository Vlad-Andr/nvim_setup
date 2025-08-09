return {
  -- Themes & Appearance
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "mocha", -- latte, frappe, macchiato, mocha
        transparent_background = false,
        term_colors = true,
      })
      vim.cmd.colorscheme("catppuccin")
    end,
  },

  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
  },

  {
    "navarasu/onedark.nvim",
    lazy = false,
    priority = 1000,
  },

  {
    "projekt0n/github-nvim-theme",
    lazy = false,
    priority = 1000,
  },

  {
    "maxmx03/fluoromachine.nvim",
    lazy = false,
    priority = 1000,
  },

  {
    "olivercederborg/poimandres.nvim",
    lazy = false,
    priority = 1000,
  },

  {
    "Tsuzat/NeoSolarized.nvim",
    lazy = false,
    priority = 1000,
  }
}

