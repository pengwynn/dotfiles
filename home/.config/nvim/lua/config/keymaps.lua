-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- rex-navigator: LazyVim's defaults map <C-h/j/k/l> to plain window moves,
-- which never hand off to Rex. Point them back at rex-navigator.
local ok, nav = pcall(require, "rex-navigator")
if ok then
  vim.keymap.set("n", "<C-h>", nav.left, { desc = "Go to Left Split or Rex Pane" })
  vim.keymap.set("n", "<C-j>", nav.down, { desc = "Go to Lower Split or Rex Pane" })
  vim.keymap.set("n", "<C-k>", nav.up, { desc = "Go to Upper Split or Rex Pane" })
  vim.keymap.set("n", "<C-l>", nav.right, { desc = "Go to Right Split or Rex Pane" })
end

-- Ported from ~/.vimrc ---------------------------------------------------
-- Not ported: <C-hjkl> (rex-navigator above), < > reselect and Y (already
-- defaults), <space> hlsearch toggle (space is the leader), <leader>g GFiles
-- and <leader>t Tagbar (clash with LazyVim's git/test groups; use snacks).
local map = vim.keymap.set

-- Navigation
map({ "n", "v", "o" }, "<up>", "g<up>", { desc = "Up (display line)" })
map({ "n", "v", "o" }, "<down>", "g<down>", { desc = "Down (display line)" })
-- NOTE: shadows LazyVim's <S-h>/<S-l> prev/next buffer (use [b / ]b instead)
map({ "n", "v", "o" }, "H", "^", { desc = "Start of line" })
map("n", "L", "$", { desc = "End of line" })
map("v", "L", "$h", { desc = "End of line" })
-- NOTE: <tab> is the same key as <C-i> (jumplist forward) in a terminal
map({ "n", "v" }, "<tab>", "%", { remap = true, desc = "Matching symbol" })

-- Selection / editing
map("n", "<leader>a", "ggVG", { desc = "Select all" })
map("n", "gV", "`[v`]", { desc = "Select last edited/pasted text" })
map("i", "jj", "<esc>", { desc = "Escape" })
map("v", "D", "y'>p", { desc = "Duplicate selection" })
map("v", "<C-r>", [["hy:%s/<C-r>h//g<left><left>]], { desc = "Replace selection" })

-- Text
-- (was <leader>w; that is LazyVim's windows group)
map("n", "<leader>gq", "gqip", { desc = "Wrap paragraph" })
map("n", "<leader>W", [[:%s/\s\+$//e<CR>]], { desc = "Remove trailing whitespace" })
map("n", "<leader>ts", ":.! TZ='America/Chicago' date -R<CR>", { desc = "Insert timestamp" })

-- Toggles
map("n", "<leader>p", ":set invpaste paste?<CR>", { desc = "Toggle paste" })
map("n", "<F9>", ":set ignorecase! ignorecase?<CR>", { desc = "Toggle ignorecase" })

-- Files
map("n", "<leader>cp", ":let @+=expand('%:p')<CR>", { desc = "Copy file path" })
map("n", "<leader>ev", ":e $MYVIMRC<CR>", { desc = "Edit vimrc" })
map("c", "w!!", "%!sudo tee > /dev/null %", { desc = "Write as sudo" })
