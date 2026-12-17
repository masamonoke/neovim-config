return {
  "yamatsum/nvim-cursorline",
  config = function ()
    require('nvim-cursorline').setup {
      cursorword = {
        enable = true,
        min_length = 3,
        hl = { underline = true },
      },
      cursorline = {
        enable = true,
        timeout = 100,
        number = false,
      },
      disable_filetypes = { "pdf" },
    }
  end
}
