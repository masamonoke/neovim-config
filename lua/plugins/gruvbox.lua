return {
  "ellisonleao/gruvbox.nvim",
  config = function()
    require("gruvbox").setup({
      italic = {
        strings = true,
        emphasis = true,
        comments = true,
        operators = false,
        folds = true,
      },
      undercurl = true,
      underline = true,
      inverse = true,
      contrast = "soft"
    })
    vim.o.background = "dark"
    vim.cmd("colorscheme gruvbox")
  end
}
