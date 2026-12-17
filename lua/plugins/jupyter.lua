return {
  "kiyoon/jupynium.nvim",
  config = function ()
    require("jupynium").setup({
      python_host = "python3",
      default_notebook_URL = "localhost:8888/nbclassic",
      auto_download_chromedriver = true,
      use_default_keybindings = true,
    })
  end
}
