return {
  "akinsho/toggleterm.nvim",
  keys = { "<F12>" },
  config = function ()
    require("toggleterm").setup({
      open_mapping = [[<F12>]],
      direction = "float",
    })
  end
}
