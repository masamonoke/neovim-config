return {
  "Badhi/nvim-treesitter-cpp-tools",
  cmd = { "TSCppDefineClassFunc", "TSCppMakeConcreteClass", "TSCppRuleOf3", "TSCppRuleOf5" },
  config = function ()
    require 'nt-cpp-tools'.setup({
      preview = {
        accept = '<leader>ac'
      }
    })
  end
}
