return {
  -- Simple transparent background - works with LazyVim's dashboard
  {
    "LazyVim/LazyVim",
    opts = function()
      -- Make Neovim transparent so terminal background shows through
      local function set_transparency()
        local transparent_groups = {
          "Normal",
          "NormalNC",
          "NormalFloat",
          "NeoTreeNormal",
          "NeoTreeNormalNC",
          "LineNr",
          "SignColumn",
          "StatusLine",
          "StatusLineNC",
          "TabLine",
          "TabLineFill",
          "TabLineSel",
          "VertSplit",
          "WinSeparator",
          "EndOfBuffer",
          "NonText",
          "Folded",
          "FoldColumn",
          "CursorLine", -- Optional: makes current line transparent too
        }

        for _, group in ipairs(transparent_groups) do
          vim.api.nvim_set_hl(0, group, { bg = "NONE", ctermbg = "NONE" })
        end

        -- Keep LazyVim dashboard readable with slight background
        vim.api.nvim_set_hl(0, "LazyVimDashboard", { bg = "NONE" })
        vim.api.nvim_set_hl(0, "LazyVimDashboardHeader", { bg = "NONE" })
        vim.api.nvim_set_hl(0, "LazyVimDashboardFooter", { bg = "NONE" })
      end

      -- Apply transparency after colorscheme loads
      vim.api.nvim_create_autocmd({ "ColorScheme", "VimEnter" }, {
        callback = set_transparency,
      })

      -- Toggle transparency on/off
      vim.keymap.set("n", "<leader>bg", function()
        local current_bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg
        if current_bg == nil then
          -- Restore original colorscheme
          vim.cmd("colorscheme " .. (vim.g.colors_name or "tokyonight"))
          vim.notify("Background: Opaque", vim.log.levels.INFO)
        else
          -- Make transparent
          set_transparency()
          vim.notify("Background: Transparent", vim.log.levels.INFO)
        end
      end, { desc = "Toggle background transparency" })

      -- Apply transparency immediately
      set_transparency()
    end,
  },
}
