return {
  "nvim-treesitter/nvim-treesitter",
  event = "VeryLazy",
  branch = "main",
  build = ":TSUpdate",
  config = function ()
    -- INFO: this treesitter setup not compatible with nvim version < 0.12
    require("nvim-treesitter").setup({
      install_dir = vim.fn.stdpath("data") .. "/site",
    })
  end
}
