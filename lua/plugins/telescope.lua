return {
  "nvim-telescope/telescope.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    "nvim-telescope/telescope-file-browser.nvim",
    "nvim-telescope/telescope-ui-select.nvim"
  },
  event = "VeryLazy",
  config = function ()
    local actions = require('telescope.actions')
    require("telescope").setup {
      defaults = {
        preview = {
          treesitter = false
        }
      },
      extensions = {
        file_browser = {
          theme = "ivy",
          -- disables netrw and use telescope-file-browser in its place
          hijack_netrw = true,
          mappings = {
            ["i"] = {
              -- your custom insert mode mappings
              ["<Tab>"] = false,
              ["<S-Tab>"] = false,
            },
          },
        },
      },
      pickers = {
        buffers = {
          initial_mode = "normal",
          mappings = {
            n = {
              ["dd"] = actions.delete_buffer,
            },
          },
        },
      },
    }
    require("telescope").load_extension "file_browser"
    require('telescope').load_extension('fzf')
    require('telescope').load_extension('ui-select')
  end
}
