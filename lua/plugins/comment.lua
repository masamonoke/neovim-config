return {
  "numToStr/Comment.nvim",
  keys = {
    { "gc", mode = { "n", "v" }, desc = "Comment toggle linewise" },
    { "gb", mode = { "n", "v" }, desc = "Comment toggle blockwise" },
  },
  config = function()
    require("Comment").setup({
      padding = false,
    })

    local ft = require("Comment.ft")
    ft.set("c", { "//%s", "/*%s*/" })
    ft.set("cpp", { "//%s", "/*%s*/" })
  end,
}
