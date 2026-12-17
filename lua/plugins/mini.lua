return {
  "echasnovski/mini.nvim",
  event = "VeryLazy",
  config = function ()
    require('mini.trailspace').setup()
    require('mini.indentscope').setup({
      symbol = '┃'
    })
    require('mini.notify').setup()
  end
}
