return {
  "folke/snacks.nvim",
  event = "VeryLazy",
  config = function ()
    require("snacks").setup({
      quickfile = { enabled = true },
      statuscolumn = { enabled = true },
      bufdelete = { enabled = true },
      -- I was forced to patch snacks with code inside scroll.lua in M.enable to catch state change
      -- after buffer save to mitigate problem with jumps:
      --   vim.api.nvim_create_autocmd("BufWritePost", {
      --   group = group,
      --   callback = vim.schedule_wrap(function(ev)
      --     if not M.enabled then
      --       return
      --     end
      --
      --     for _, win in ipairs(vim.fn.win_findbuf(ev.buf)) do
      --       State.get(win)
      --     end
      --   end),
      -- })
      --
      scroll = {
        enabled = true,
        animate = {
          duration = { step = 5, total = 150 },
          easing = "linear",
        },
      },
      scratch = {
        enabled = true
      }
    })
  end
}
