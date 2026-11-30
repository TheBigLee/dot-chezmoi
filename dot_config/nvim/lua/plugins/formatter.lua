-- filetypes never formatted on save; yamlfmt rewrites the indentation of the
-- whole document, which creates unrelated diffs in existing files. Still
-- available on demand via <leader>cf.
local no_format_on_save = { yaml = true }

return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  keys = {
    {
      "<leader>cf",
      function() require("conform").format({ async = true, lsp_format = "fallback" }) end,
      mode = { "n", "v" },
      desc = "Format buffer",
    },
  },
  opts = {
    formatters_by_ft = {
      lua      = { "stylua" },
      go       = { "goimports", "gofumpt" },
      json     = { "jq" },
      jsonnet  = { "jsonnetfmt" },
      sh       = { "shfmt" },
      bash     = { "shfmt" },
      markdown = { "prettier" },
      yaml     = { "yamlfmt" },
    },
    formatters = {
      yamlfmt = {
        prepend_args = { "-formatter", "indentless_arrays=true,retain_line_breaks_single=true" },
      },
    },
    format_on_save = function(bufnr)
      if vim.b[bufnr].disable_autoformat or vim.g.disable_autoformat then
        return
      end
      -- filetype may be compound, e.g. "yaml.helm-values"
      for ft in vim.bo[bufnr].filetype:gmatch("[^.]+") do
        if no_format_on_save[ft] then
          return
        end
      end
      return { timeout_ms = 1500, lsp_format = "fallback" }
    end,
  },
  init = function()
    vim.api.nvim_create_user_command("FormatDisable", function(args)
      if args.bang then
        vim.b.disable_autoformat = true
      else
        vim.g.disable_autoformat = true
      end
    end, { bang = true, desc = "Disable autoformat (! = buffer)" })
    vim.api.nvim_create_user_command("FormatEnable", function()
      vim.b.disable_autoformat = false
      vim.g.disable_autoformat = false
    end, { desc = "Enable autoformat" })
  end,
}
