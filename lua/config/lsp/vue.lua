-- Vue-specific LSP configuration
-- This handles both Vue 2 (vuels) and Vue 3 (volar) intelligently

-- If you are using mason.nvim, you can get the ts_plugin_path like this
-- local mason_registry = require 'mason-registry'
local vue_language_server_path = vim.fn.stdpath 'data' .. '/mason/packages/vue-language-server/node_modules/@vue/language-server'

-- Configure ts_ls with Vue support
require('lspconfig').ts_ls.setup {
  init_options = {
    plugins = {
      {
        name = '@vue/typescript-plugin',
        location = vue_language_server_path,
        languages = { 'vue' },
      },
    },
  },
  filetypes = { 'typescript', 'javascript', 'javascriptreact', 'typescriptreact', 'vue' },
}

-- Cache for Vue version detection
local cache = {}

local function get_project_root()
  return vim.fn.getcwd()
end

local function is_vue3()
  local root = get_project_root()
  if cache[root] ~= nil then
    return cache[root]
  end

  local package_json = vim.fn.findfile('package.json', '.;')
  if package_json == '' then
    cache[root] = false
    return false
  end

  local file = io.open(package_json, 'r')
  if not file then
    cache[root] = false
    return false
  end

  local content = file:read '*a'
  file:close()

  local is_vue3 = content:match '"vue"%s*:%s*"[^"]*3'
  cache[root] = is_vue3 ~= nil
  return cache[root]
end

local function select_lsp(client, bufnr)
  if vim.bo[bufnr].filetype ~= 'vue' then
    return
  end

  local vue3 = is_vue3()
  if vue3 and client.name == 'vuels' then
    vim.schedule(function()
      print 'Disabling Vetur for Vue 3'
    end)
    vim.lsp.stop_client(client.id, true)
  elseif not vue3 and client.name == 'volar' then
    vim.schedule(function()
      print 'Disabling Volar for Vue 2'
    end)
    vim.lsp.stop_client(client.id, true)
  else
    vim.schedule(function()
      print('LSP Active: ' .. client.name)
    end)
  end
end

local lspconfig = require 'lspconfig'

lspconfig.volar.setup {
  filetypes = { 'vue' },
  on_attach = select_lsp,
}

lspconfig.vuels.setup {
  filetypes = { 'vue' },
  on_attach = select_lsp,
}
