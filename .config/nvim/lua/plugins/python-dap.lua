return {
  -- Core debugging engine
  { "mfussenegger/nvim-dap" },
  
  -- Python debugging adapter
  {
    "mfussenegger/nvim-dap-python",
    ft = "python",
    dependencies = {
      "mfussenegger/nvim-dap",
      "rcarriga/nvim-dap-ui",
    },
    config = function()
      local path = vim.fn.exepath("debugpy")
      require("dap-python").setup(path)
      
      -- Keybindings for Python debugging
      vim.keymap.set('n', '<F5>', require 'dap'.continue)
      vim.keymap.set('n', '<F10>', require 'dap'.step_over)
      vim.keymap.set('n', '<F11>', require 'dap'.step_into)
      vim.keymap.set('n', '<F12>', require 'dap'.step_out)
      vim.keymap.set('n', '<leader>b', require 'dap'.toggle_breakpoint)
      vim.keymap.set('n', '<leader>B', function()
        require 'dap'.set_breakpoint(vim.fn.input('Breakpoint condition: '))
      end)
      vim.keymap.set('n', '<leader>lp', function()
        require 'dap'.set_breakpoint(nil, nil, vim.fn.input('Log point message: '))
      end)
      vim.keymap.set('n', '<leader>dr', require 'dap'.repl.open)
      vim.keymap.set('n', '<leader>dl', require 'dap'.run_last)
    end,
  },

  -- DAP UI for better debugging interface
  {
    "rcarriga/nvim-dap-ui",
    dependencies = {
      "mfussenegger/nvim-dap",
      "nvim-neotest/nvim-nio",
    },
    config = function()
      require("dapui").setup({
        layouts = {
          {
            elements = {
              { id = "scopes", size = 0.25 },
              { id = "breakpoints", size = 0.25 },
              { id = "stacks", size = 0.25 },
              { id = "watches", size = 0.25 },
            },
            position = "left",
            size = 40,
          },
          {
            elements = {
              { id = "repl", size = 0.5 },
              { id = "console", size = 0.5 },
            },
            position = "bottom",
            size = 10,
          },
        },
      })

      -- Auto open DAP UI when debugging starts
      require("dap").listeners.before.attach.dapui_config = function()
        require("dapui").open()
      end
      require("dap").listeners.before.launch.dapui_config = function()
        require("dapui").open()
      end
      require("dap").listeners.before.event_terminated.dapui_config = function()
        require("dapui").close()
      end
      require("dap").listeners.before.event_exited.dapui_config = function()
        require("dapui").close()
      end
    end,
  },
}