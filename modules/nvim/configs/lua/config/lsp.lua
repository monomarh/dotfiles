vim.diagnostic.config({
  underline = true,

  virtual_text = {
    spacing = 4,
    source = "if_many",
  },

  signs = true,

  severity_sort = true,

  float = {
    border = "rounded",
  },
})

vim.lsp.config("lua_ls", {
  cmd = { "lua-language-server" },

  filetypes = {
    "lua",
  },

  root_markers = {
    ".luarc.json",
    ".luarc.jsonc",
    ".git",
  },
})

vim.lsp.enable({
  "lua_ls",
})
