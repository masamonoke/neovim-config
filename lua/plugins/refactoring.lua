return {
  "ThePrimeagen/refactoring.nvim",
  cmd = { "Refactor" },
  config = function ()
    require("refactoring").setup()
  end
}
