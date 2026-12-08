local prettier_configs = {
  ".prettierrc",
  ".prettierrc.json",
  ".prettierrc.yaml",
  ".prettierrc.yml",
  ".prettierrc.js",
  ".prettierrc.cjs",
  ".prettierrc.mjs",
  "prettier.config.js",
  "prettier.config.cjs",
  "prettier.config.mjs",
}

local function prettier_or(fallback)
  return function(bufnr)
    if vim.fs.root(bufnr, prettier_configs) then
      return { "prettier" }
    end
    return fallback
  end
end

return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  opts = {
    formatters_by_ft = {
      eruby = { "htmlbeautifier" },
      ruby = { "standardrb" },
      markdown = prettier_or({ "markdownlint" }),
      yaml = prettier_or({ "yamlfix" }),
      json = prettier_or({ "jq" }),
      jsonc = prettier_or({}),
      css = prettier_or({}),
      scss = prettier_or({}),

      javascript = { "prettier", stop_after_first = true },
      typescript = { "prettier", stop_after_first = true },
      javascriptreact = { "prettier", stop_after_first = true },
      typescriptreact = { "prettier", stop_after_first = true },

      lua = { "stylua" },
      go = { "goimports", "gofumpt" },
      rust = { "rustfmt" },
      c = { "clang-format" },
      cpp = { "clang-format" },

      ["_"] = { "trim_whitespace" },
    },
  },
}
