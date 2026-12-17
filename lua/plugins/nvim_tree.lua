return {
  "nvim-tree/nvim-tree.lua",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  cmd = { "NvimTreeToggle" },
  config = function()
    require("nvim-tree").setup({
      view = {
        width = 70,
      },
      renderer = {
        indent_markers = {
          enable = true,
        },
      },
    })
  end,
}
