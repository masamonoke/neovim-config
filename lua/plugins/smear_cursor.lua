return {
  "sphamba/smear-cursor.nvim",
  event = "VeryLazy",
  config = function ()
    require('smear_cursor').setup({
      smear_to_cmd = false
    })
  end
}
