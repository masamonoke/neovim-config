return {
  "kevalin/mermaid.nvim",
  cmd = { "MermaidPreview" },
  config = function ()
    require("mermaid").setup()
  end
}
