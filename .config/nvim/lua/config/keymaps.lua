-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
local Util = require("lazyvim.util")

vim.keymap.del("n", "<leader>fn")
vim.keymap.del("n", "<leader>fT")
vim.keymap.del("n", "<leader>ft")
vim.keymap.del({ "n", "x" }, "j")
vim.keymap.del({ "n", "x" }, "k")
-- vim.keymap.del("n", "<leader>f")

vim.keymap.del("n", "<leader>qq")

vim.keymap.del("n", "S")

local function map(mode, lhs, rhs, opts)
  local keys = require("lazy.core.handler").handlers.keys
  ---@cast keys LazyKeysHandler
  -- do not create the keymap if a lazy keys handler exists
  if not keys.active[keys.parse({ lhs, mode = mode }).id] then
    opts = opts or {}
    opts.silent = opts.silent ~= false
    if opts.remap and not vim.g.vscode then
      opts.remap = nil
    end
    vim.keymap.set(mode, lhs, rhs, opts)
  end
end

--Cant live without
map("i", "jk", "<esc>", { desc = "jk to escape" })

-- JK to insert normal mode
map("t", "JK", "<C-\\><C-n>", { desc = "Terminal JK to Nvim escape" })

vim.cmd([[
  " remap j k and to treat 'false' new lines as new line, also keep center
  nnoremap j gjzz
  nnoremap k gkzz

  " Also do it for all the other stuff
  nnoremap } }zz
  nnoremap { {zz
  nnoremap G Gzz
  nnoremap gd gdzz
  nnoremap n nzz
  nnoremap N Nzz
  nnoremap * *zz
  nnoremap # #zz
  nnoremap g* g*zz
  nnoremap g# g#zz
  nnoremap <C-O> <C-O>zz
  nnoremap <C-I> <C-I>zz
  nnoremap <C-]> <C-]>zz
]])

-- Move to window using the <ctrl> hjkl keys
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window", remap = true })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window", remap = true })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window", remap = true })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window", remap = true })
