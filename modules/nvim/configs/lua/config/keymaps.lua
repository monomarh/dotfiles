local map = vim.keymap.set

local opts = {
  noremap = true,
  silent = true,
}

-- Space = Leader
-- <Space> + ff = Find Files
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", opts)

-- Space + fg = Find text with ripgrep
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", opts)

-- Space + fb = Find open buffers
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", opts)

-- Space + fh = Find help
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", opts)

-- Space + e = File explorer
map("n", "<leader>e", "<cmd>Oil<CR>", opts)

-- Ctrl + h = Move to left window
map("n", "<C-h>", "<C-w>h", opts)

-- Ctrl + j = Move to lower window
map("n", "<C-j>", "<C-w>j", opts)

-- Ctrl + k = Move to upper window
map("n", "<C-k>", "<C-w>k", opts)

-- Ctrl + l = Move to right window
map("n", "<C-l>", "<C-w>l", opts)

-- Space + gd = Go to definition
map("n", "<leader>gd", vim.lsp.buf.definition, opts)

-- Space + gr = Find references
map("n", "<leader>gr", vim.lsp.buf.references, opts)

-- Space + K = Hover documentation
map("n", "<leader>K", vim.lsp.buf.hover, opts)

-- Space + ca = Code action
map("n", "<leader>ca", vim.lsp.buf.code_action, opts)

-- Space + rn = Rename symbol
map("n", "<leader>rn", vim.lsp.buf.rename, opts)

-- Space + d = Show diagnostic
map("n", "<leader>d", vim.diagnostic.open_float, opts)

-- [d = Previous diagnostic
map("n", "[d", vim.diagnostic.goto_prev, opts)

-- ]d = Next diagnostic
map("n", "]d", vim.diagnostic.goto_next, opts)

-- Space + q = Diagnostics list
map("n", "<leader>q", vim.diagnostic.setloclist, opts)

-- Space + h = Clear search highlight
map("n", "<leader>h", "<cmd>nohlsearch<CR>", opts)

-- Space + / = Toggle comment
-- This will be provided by mini.comment later if we decide to add it.

-- Space + gp = Preview current Git hunk
map("n", "<leader>gp", function()
  require("gitsigns").preview_hunk()
end)

-- Space + gs = Stage current Git hunk
map("n", "<leader>gs", function()
  require("gitsigns").stage_hunk()
end)

-- Space + gr = Reset current Git hunk
map("n", "<leader>gR", function()
  require("gitsigns").reset_hunk()
end)

-- ]c = Next Git hunk
map("n", "]c", function()
  require("gitsigns").next_hunk()
end)

-- [c = Previous Git hunk
map("n", "[c", function()
  require("gitsigns").prev_hunk()
end)
