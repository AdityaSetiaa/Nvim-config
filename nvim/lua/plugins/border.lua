return {
  {
    "LazyVim/LazyVim",
    opts = function()
      -- Remove all border highlights and dark outlines
      local function remove_borders()
        local border_groups = {
          -- Window borders
          "WinSeparator",
          "VertSplit",
          "FloatBorder",
          "NormalFloat",

          -- Status line borders
          "StatusLine",
          "StatusLineNC",
          "StatusLineSeparator",

          -- Tab line borders
          "TabLine",
          "TabLineFill",
          "TabLineSel",
          "TabLineSeparator",

          -- Buffer line borders (if using)
          "BufferLineSeparator",
          "BufferLineSeparatorSelected",
          "BufferLineSeparatorVisible",
          "BufferLineOffsetSeparator",

          -- Telescope borders
          "TelescopeBorder",
          "TelescopePromptBorder",
          "TelescopeResultsBorder",
          "TelescopePreviewBorder",

          -- LSP/Diagnostic borders
          "DiagnosticSignError",
          "DiagnosticSignWarn",
          "DiagnosticSignInfo",
          "DiagnosticSignHint",

          -- Completion menu borders
          "Pmenu",
          "PmenuBorder",
          "CmpItemMenu",

          -- Neo-tree borders
          "NeoTreeWinSeparator",
          "NeoTreeBorder",

          -- Which-key borders
          "WhichKeyBorder",

          -- Notify borders
          "NotifyBorder",

          -- Mason borders
          "MasonBorder",

          -- Lazy borders
          "LazyBorder",
        }

        -- Make all borders transparent/invisible
        for _, group in ipairs(border_groups) do
          vim.api.nvim_set_hl(0, group, {
            bg = "NONE",
            fg = "NONE",
            ctermbg = "NONE",
            ctermfg = "NONE",
          })
        end

        -- Specifically target the dark violet/purple borders you're seeing
        vim.api.nvim_set_hl(0, "WinSeparator", { fg = "NONE", bg = "NONE" })
        vim.api.nvim_set_hl(0, "VertSplit", { fg = "NONE", bg = "NONE" })

        -- Remove any remaining outline effects
        vim.api.nvim_set_hl(0, "Visual", { bg = "#3e4451", fg = "NONE" })
        vim.api.nvim_set_hl(0, "CursorLine", { bg = "NONE", underline = false })
        vim.api.nvim_set_hl(0, "CursorColumn", { bg = "NONE" })
      end

      -- Apply border removal
      vim.api.nvim_create_autocmd({ "ColorScheme", "VimEnter" }, {
        callback = remove_borders,
      })

      -- Command to manually remove borders
      vim.api.nvim_create_user_command("RemoveBorders", remove_borders, {
        desc = "Remove all dark borders and outlines",
      })

      -- Keymap to toggle borders
      vim.keymap.set("n", "<leader>tb", function()
        remove_borders()
        vim.notify("Borders removed", vim.log.levels.INFO)
      end, { desc = "Remove dark borders" })

      -- Also set some vim options to minimize borders
      vim.opt.fillchars = {
        horiz = " ",
        horizup = " ",
        horizdown = " ",
        vert = " ",
        vertleft = " ",
        vertright = " ",
        verthoriz = " ",
        fold = " ",
        eob = " ", -- suppress ~ at EndOfBuffer
        diff = "╱", -- alternatives = ⣿ ░ ─
        msgsep = " ",
        foldopen = "▾",
        foldsep = "│",
        foldclose = "▸",
      }

      -- Remove line number column separator
      vim.opt.signcolumn = "no"

      -- Apply immediately
      remove_borders()
    end,
  },
}
