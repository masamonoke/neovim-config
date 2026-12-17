return {
  "etieppo/scaled_markdown.nvim",
  config = function ()
    require('scaled_markdown').setup({
      mods = {
        heading = { fg = { '#ffffff' } },
      }
    })
  end
}
