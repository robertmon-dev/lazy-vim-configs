local root_markers = {
  "pnpm-workspace.yaml",
  "turbo.json",
  "nx.json",
  "lerna.json",
  ".git",
}

local lockfiles = { "package-lock.json", "yarn.lock", "pnpm-lock.yaml", "bun.lockb", "bun.lock" }

local native_cache = {}

local function native_ts_bin(root)
  if not root then
    return nil
  end
  if native_cache[root] == nil then
    local bin = false
    local preview = root .. "/node_modules/.bin/tsgo"
    local ok, pkg = pcall(vim.fn.readfile, root .. "/node_modules/typescript/package.json")
    local version = ok and table.concat(pkg, "\n"):match('"version"%s*:%s*"(%d+)%.') or nil
    if version and tonumber(version) >= 7 then
      bin = root .. "/node_modules/.bin/tsc"
    elseif vim.fn.executable(preview) == 1 then
      bin = preview
    end
    native_cache[root] = bin
  end
  return native_cache[root] or nil
end

local function project_root(bufnr)
  return vim.fs.root(bufnr, { lockfiles, { ".git" } })
end

local function workspace_root_dir(bufnr, on_dir)
  if native_ts_bin(project_root(bufnr)) then
    return
  end
  local fname = vim.api.nvim_buf_get_name(bufnr)
  on_dir(vim.fs.root(fname, "tsconfig.json") or vim.fs.root(fname, root_markers))
end

local function native_root_dir(bufnr, on_dir)
  local root = project_root(bufnr)
  if native_ts_bin(root) then
    on_dir(root)
  end
end

local watch_options = {
  watchFile = "useFsEventsOnParentDirectory",
  watchDirectory = "useFsEvents",
  fallbackPolling = "dynamicPriority",
  synchronousWatchDirectory = false,
  excludeDirectories = {
    "**/node_modules",
    "**/.git",
    "**/dist",
    "**/build",
    "**/.next",
    "**/coverage",
    "**/.turbo",
    "**/.devenv",
    "**/.direnv",
    "**/.claude",
  },
}

local inlay_hints_off = {
  enumMemberValues = { enabled = false },
  functionLikeReturnTypes = { enabled = false },
  parameterNames = { enabled = "none" },
  parameterTypes = { enabled = false },
  propertyDeclarationTypes = { enabled = false },
  variableTypes = { enabled = false },
}

local vtsls_settings = {
  enableMoveToFileCodeAction = true,
  autoUseWorkspaceTsdk = true,
  experimental = {
    completion = {
      enableServerSideFuzzyMatch = true,
      entriesLimit = 50,
    },
  },
  tsserver = {
    globalPlugins = {},
  },
}

local typescript_settings = {
  preferences = {
    includePackageJsonAutoImports = "auto",
    importModuleSpecifier = "shortest",
    preferTypeOnlyAutoImports = true,
  },
  disableAutomaticTypeAcquisition = true,
  updateImportsOnFileMove = { enabled = "always" },
  suggest = {
    completeFunctionCalls = true,
    autoImports = true,
  },
  validate = { enable = true },
  tsserver = {
    maxTsServerMemory = 12288,
    watchOptions = watch_options,
  },
  inlayHints = inlay_hints_off,
}

local javascript_settings = {
  updateImportsOnFileMove = { enabled = "always" },
  suggest = { completeFunctionCalls = true },
  inlayHints = inlay_hints_off,
}

return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      vtsls = {
        root_dir = workspace_root_dir,
        settings = {
          complete_function_calls = true,
          vtsls = vtsls_settings,
          typescript = typescript_settings,
          javascript = javascript_settings,
        },
      },
      tsgo = {
        mason = false,
        cmd = function(dispatchers, config)
          local bin = native_ts_bin((config or {}).root_dir) or "tsgo"
          return vim.lsp.rpc.start({ bin, "--lsp", "--stdio" }, dispatchers)
        end,
        filetypes = {
          "javascript",
          "javascriptreact",
          "javascript.jsx",
          "typescript",
          "typescriptreact",
          "typescript.tsx",
        },
        root_dir = native_root_dir,
        settings = {
          typescript = {
            preferences = typescript_settings.preferences,
            inlayHints = inlay_hints_off,
          },
          javascript = { inlayHints = inlay_hints_off },
        },
      },
    },
  },
}
