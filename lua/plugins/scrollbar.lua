return {
  "mihovilrak/scroll.nvim",
  event = "VeryLazy",
  config = function ()
    require("scroll").setup({
      minimap = false,
      marks = {
        git = true,
        diagnostics = { severity = { min = vim.diagnostic.severity.WARN } },
      },
      visibility = "always",
      horizontal = {
        enabled = false,
      }
    })
  end
}
