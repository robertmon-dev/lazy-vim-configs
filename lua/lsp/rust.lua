local function project_settings(project_root, default_settings)
  local path = project_root and vim.fs.joinpath(project_root, "rust-analyzer.json")
  if not path or vim.fn.filereadable(path) == 0 then
    return default_settings
  end

  local ok, local_settings = pcall(vim.json.decode, table.concat(vim.fn.readfile(path), "\n"))
  if not ok or type(local_settings) ~= "table" then
    vim.notify("Could not decode " .. path, vim.log.levels.WARN)
    return default_settings
  end

  local overrides = local_settings["rust-analyzer"] or local_settings
  return vim.tbl_deep_extend("force", default_settings, { ["rust-analyzer"] = overrides })
end

local function rust_analyzer_cmd()
  local mason_bin = vim.fs.joinpath(vim.fn.stdpath("data"), "mason", "bin", "rust-analyzer")
  if vim.fn.executable(mason_bin) == 1 then
    return { mason_bin }
  end
  return { "rust-analyzer" }
end

return {
  {
    "mrcjkb/rustaceanvim",
    version = "^9",
    ft = { "rust" },
    init = function()
      vim.g.rustaceanvim = {
        server = {
          cmd = rust_analyzer_cmd,
          settings = project_settings,
          default_settings = {
            ["rust-analyzer"] = {
              checkOnSave = true,
              check = {
                command = "clippy",
                extraArgs = { "--no-deps" },
              },
              cargo = {
                allFeatures = true,
                buildScripts = {
                  enable = true,
                },
              },
              procMacro = {
                enable = true,
              },
              inlayHints = {
                lifetimeElisionHints = {
                  enable = "always",
                  useParameterNames = true,
                },
                closureReturnTypeHints = { enable = "always" },
              },
            },
          },
        },
      }
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        rust_analyzer = { enabled = false },
      },
    },
  },
  {
    "Saecki/crates.nvim",
    event = { "BufRead Cargo.toml", "BufNewFile Cargo.toml" },
    config = function()
      require("crates").setup({})
    end,
  },
}
