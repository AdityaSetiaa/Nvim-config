return {
  {
    "akinsho/toggleterm.nvim",
    cmd = { "ToggleTerm", "TermExec" },        -- lazy load
    keys = { "<leader>t", "<leader>tf", "<leader>gg", "<leader><Down>" },

    config = function()
      require("toggleterm").setup({
        size = function(term)
          if term.direction == "horizontal" then return 15 end
          if term.direction == "vertical" then return math.floor(vim.o.columns * 0.4) end
          return 20
        end,
        start_in_insert = true,
        persist_size = true,
        direction = "horizontal",
        close_on_exit = false,
        auto_scroll = true,
      })

      local Terminal = require("toggleterm.terminal").Terminal

      local function get_dir()
        local file = vim.api.nvim_buf_get_name(0)
        if file == "" then return vim.fn.getcwd() end
        return vim.fn.fnamemodify(file, ":h")
      end

      local main = Terminal:new({ direction = "horizontal", hidden = true })
      local float = Terminal:new({ direction = "float", hidden = true })
      local lazygit = Terminal:new({ cmd = "lazygit", direction = "float", hidden = true })

      _G.toggle_term = function()
        main.dir = get_dir()
        main:toggle()
      end

      _G.toggle_float = function()
        float.dir = get_dir()
        float:toggle()
      end

      _G.toggle_lazygit = function()
        lazygit.dir = get_dir()
        lazygit:toggle()
      end

      local opts = { noremap = true, silent = true }

      -- Terminal keymaps
      vim.keymap.set("n", "<leader>t", "<cmd>lua toggle_term()<CR>", opts)
      vim.keymap.set("n", "<leader><Down>", "<cmd>lua toggle_term()<CR>", opts) -- Space + ↓
      vim.keymap.set("n", "<leader>tf", "<cmd>lua toggle_float()<CR>", opts)
      vim.keymap.set("n", "<leader>gg", "<cmd>lua toggle_lazygit()<CR>", opts)

      -- Exit terminal mode
      vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], opts)
    end,
  },
}
