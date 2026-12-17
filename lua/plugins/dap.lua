return {
  "mfussenegger/nvim-dap",

  dependencies = {
    "rcarriga/nvim-dap-ui",
    "nvim-neotest/nvim-nio",
  },

  keys = {
    {
      "<leader>sd",
      function() require("dap").continue() end,
      desc = "Debug: start / continue",
    },
    {
      "<F7>",
      function() require("dap").step_over() end,
      desc = "Debug: step over",
    },
    {
      "<F8>",
      function() require("dap").step_into() end,
      desc = "Debug: step into",
    },
    {
      "<F9>",
      function() require("dap").step_out() end,
      desc = "Debug: step out",
    },
    {
      "<leader>db",
      function() require("dap").toggle_breakpoint() end,
      desc = "Debug: toggle breakpoint",
    },
    {
      "<leader>du",
      function() require("dapui").toggle() end,
      desc = "Debug: toggle UI",
    },
    {
      "<leader>dq",
      function() require("dap").terminate() end,
      desc = "Debug: terminate",
    },
    {
      "<leader>dc",
      function() require("dap").continue() end,
      desc = "Debug: start / continue",
    },
    {
      "<leader>dB",
      function() require("dap").clear_breakpoints() end,
      desc = "Debug: clear all breakpoints"
    }
  },

  config = function()
    local dap = require("dap")
    local dapui = require("dapui")

    dapui.setup()

    dap.adapters.lldb = {
      type = "executable",
      command = "/opt/homebrew/Cellar/lldb/23.1.7_1/bin/lldb-dap",
      name = "lldb",
    }

    dap.configurations.cpp = {
      {
        name = "Launch with LLDB",
        type = "lldb",
        request = "launch",
        program = "Master PDF Editor.app/Contents/MacOS/Master PDF Editor",
        cwd = "${workspaceFolder}",
        stopOnEntry = false,
        args = {},
      },
    }

    dap.configurations.c = vim.deepcopy(dap.configurations.cpp)

    dap.listeners.after.event_initialized["dapui"] = function()
      dapui.open()
    end

    dap.listeners.before.event_terminated["dapui"] = function()
      dapui.close()
    end

    dap.listeners.before.event_exited["dapui"] = function()
      dapui.close()
    end
  end,

vim.api.nvim_set_hl(0, "DapBreakpoint", { fg = "#e51400" });

vim.fn.sign_define("DapBreakpoint", {
  text = "●",
  texthl = "DapBreakpoint",
  linehl = "",
  numhl = "",
})
}
