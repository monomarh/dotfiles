return {
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },

    opts = {
      formatters_by_ft = {
        lua = { "stylua" },

        python = {
          "ruff_format",
        },

        javascript = {
          "prettier",
        },

        javascriptreact = {
          "prettier",
        },

        typescript = {
          "prettier",
        },

        typescriptreact = {
          "prettier",
        },

        json = {
          "prettier",
        },

        yaml = {
          "prettier",
        },

        markdown = {
          "prettier",
        },

        nix = {
          "remote_nixfmt"
        },
      },

      formatter = {
        remote_nixfmt = {
          command = "ssh",
          args = {
            "bee",
            "nixfmt",
          },

          stdin = true,
        },
      },

      format_on_save = {
        timeout_ms = 500,
        lsp_fallback = true,
      },
    },
  },
}
