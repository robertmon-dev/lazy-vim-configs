local config_markers = { ".oxlintrc.json", ".oxlintrc.jsonc", "oxlint.config.ts" }

local function top_level_root_dir(bufnr, on_dir)
  local git = vim.fs.root(bufnr, ".git")
  local root = git and vim.fs.root(git, config_markers) or vim.fs.root(bufnr, config_markers)
  if root then
    on_dir(root)
  end
end

return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      oxlint = {
        mason = false,
        root_dir = top_level_root_dir,
        settings = {
          typeAware = false,
          fixKind = "safe_fix",
        },
      },
    },
  },
}
