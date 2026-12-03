return {
  {
    "nvim-treesitter/nvim-treesitter",

    lazy = false,

    build = ":TSUpdate",

    config = function()
      local install_dir = vim.fn.stdpath("data") .. "/site"

      vim.opt.runtimepath:prepend(install_dir)

      require("nvim-treesitter").setup({
        install_dir = install_dir,
      })

      require("nvim-treesitter").install({
        "bash",
        "go",
        "lua",
        "vim",
        "vimdoc",
        "query",
        "nix",
        "bash",
        "json",
        "yaml",
        "markdown",
        "markdown_inline",
      })
    end,
  },
}
