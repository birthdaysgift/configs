local items = require("lib/objects").items
local iter = require("lib/objects").iter
local len = require("lib/objects").len
local find_in_parents = require("lib/paths").find_in_parents

return {
  {
    "mfussenegger/nvim-lint",
    config = function()

      local triggers = {
        ["ruff"] = {
          markers = { ".ruff.toml", },
          filetypes = { "python", },
        },
        ["mypy"] = {
          markers = { ".mypy.ini", },
          filetypes = { "python", },
        },
        ["shellcheck"] = {
          markers = {},
          filetypes = { "sh", },
        },
      }

      local function has_marker(markers)
        if len(markers) == 0 then
          return true
        end
        for marker in iter(markers) do
          if find_in_parents(marker, vim.api.nvim_buf_get_name(0)) then
            return true
          end
        end
        return false
      end

      local function has_filetype(filetypes)
        for filetype in iter(filetypes) do
          if vim.bo.filetype == filetype then
            return true
          end
        end
        return false
      end

      local lint_enabled = true
      vim.keymap.set(
        "n",
        "<leader>ol",
        function()
          vim.diagnostic.reset()
          lint_enabled = not lint_enabled
        end,
        { desc = "Toglle linters" }
      )

      vim.api.nvim_create_autocmd(
        {
          "BufEnter",
          "BufWritePost",
        }, {
          callback = function()
            if not lint_enabled then
              return
            end
            for linter, configuration in pairs(triggers) do
              if (
                has_marker(configuration["markers"])
                and has_filetype(configuration["filetypes"])
              ) then
                require("lint").try_lint(linter, { ignore_errors = true })
              end
            end
          end,
        }
      )

    end,
  },
}
