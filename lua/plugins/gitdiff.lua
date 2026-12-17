return {
  "CoreyKaylor/diffbandit.nvim",
  cmd = { "DiffBanditGit", "DiffBanditGitCurrent" },
  config = function ()
    require("diffbandit").setup()
  end
}
