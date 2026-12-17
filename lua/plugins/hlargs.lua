return {
  "m-demare/hlargs.nvim",
  event = "VeryLazy",
  config = function ()
    require('hlargs').setup({
      hl_priority = 130
    })
  end
}
