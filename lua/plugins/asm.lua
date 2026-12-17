return {
  "0xdeadf1sh/AssemblyForNeovim",
  keys = { { "<leader>A", desc = "Assembly helper" } },
  config = function ()
    require("asm").setup({ key = "<leader>A"})
  end
}
