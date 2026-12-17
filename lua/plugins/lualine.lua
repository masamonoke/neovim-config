return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  config = function ()
    vim.api.nvim_set_hl(0, "StatusLine", { reverse = false })
    vim.api.nvim_set_hl(0, "StatusLineNC", { reverse = false })

    local function macro_recording()
      local register = vim.fn.reg_recording()

      if register == "" then
        return ""
      end

      return "󰑋 REC @" .. register
    end
    vim.api.nvim_create_autocmd({ "RecordingEnter", "RecordingLeave" }, {
      callback = function()
        require("lualine").refresh({ scope = "all" })
      end,
    })
    require("lualine").setup({
      sections = {
        lualine_x = {
          {
            macro_recording,
            color = { fg = "#ff5555", gui = "bold" },
          },
          "encoding",
          "fileformat",
          "filetype",
        },
        lualine_c = {
          { "filename", symbols = { modified = "" } },
          {
            function() return vim.bo.modified and "● Uncommited changes" or "" end,
            color = { fg = "#00ff5f", gui = "bold" },
          },
        },
      },
    })
  end
}
