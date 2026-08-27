local ts_fallback_dir = vim.fs.normalize(vim.fn.stdpath("data") .. "/lsp-tsdk")
local ts_fallback_tsdk = ts_fallback_dir .. "/node_modules/typescript/lib"

local function ensure_fallback_tsdk()
  if vim.uv.fs_stat(ts_fallback_tsdk .. "/tsserverlibrary.js") then
    return
  end
  vim.notify("Installing TypeScript 6 (fallback for LSP)...", vim.log.levels.INFO)
  vim.fn.mkdir(ts_fallback_dir, "p")
  local pkg_json = ts_fallback_dir .. "/package.json"
  if vim.fn.filereadable(pkg_json) == 0 then
    vim.fn.writefile({ "{}" }, pkg_json)
  end
  vim.system({ "npm", "install", "typescript@npm:@typescript/typescript6" }, { cwd = ts_fallback_dir }, function(obj)
    vim.schedule(function()
      if obj.code == 0 then
        vim.notify("TypeScript 6 (fallback LSP) installed correctly.", vim.log.levels.INFO)
      else
        vim.notify("Error installing TypeScript 6 fallback:\n" .. (obj.stderr or ""), vim.log.levels.ERROR)
      end
    end)
  end)
end

local function get_typescript_server_path(root_dir)
  if root_dir then
    local local_ts = root_dir .. "/node_modules/typescript/lib"
    if vim.uv.fs_stat(local_ts .. "/tsserverlibrary.js") then
      return local_ts
    end
  end

  local mason_ts = vim.fs.normalize(
    vim.fn.stdpath("data") .. "/mason/packages/typescript-language-server/node_modules/typescript/lib"
  )
  if vim.uv.fs_stat(mason_ts .. "/tsserverlibrary.js") then
    return mason_ts
  end

  if vim.uv.fs_stat(ts_fallback_tsdk .. "/tsserverlibrary.js") then
    return ts_fallback_tsdk
  end
  ensure_fallback_tsdk()
  return nil
end

local server_config = {
  clangd = {
    inlay_hints = false,
    filetypes = { "c", "cpp", "objc", "objcpp", "arduino" },
    cmd = {
      "clangd",
    }
  },
  lua_ls = {
    settings = {
      Lua = {
        runtime = {
          version = "LuaJIT"
        },
        diagnostics = {
          globals = { "vim" }
        },
        workspace = {
          library = { vim.env.VIMRUNTIME }
        }
      }
    }
  },
  ts_ls = {},
  html = {},
  cssls = {},
  pyright = {},
  biome = {},
  jsonls = {},
  prismals = {},
  gopls = {},
  oxlint = {},
  oxfmt = {},
  astro = {
    init_options = {
      typescript = {
        tsdk = get_typescript_server_path(vim.fn.getcwd())
      }
    },
  },
}

local capabilities = vim.lsp.protocol.make_client_capabilities()
for server_name, server_opts in pairs(server_config) do
  server_opts.capabilities = capabilities
  vim.lsp.config[server_name] = server_opts
  vim.lsp.enable(server_name)
end

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = { "*.c", "*.cpp", "*.lua" },
  callback = function(args)
    vim.lsp.buf.format({ bufnr = args.buf, async = false })
  end
})
