return {
  {
    "wassimk/rex-navigator.nvim",
    version = "*",
    lazy = false, -- keymaps must exist before the first <C-h/j/k/l> arrives from Rex
    init = function()
      -- rex-navigator only hands off to Rex when REX_SESSION is set, but Rex
      -- 1.0.x sets only REX_BLOCK. Rex accepts a block ID wherever it takes a
      -- session, so use the pane's ID.
      if (vim.env.REX_SESSION or "") == "" and (vim.env.REX_BLOCK or "") ~= "" then
        vim.env.REX_SESSION = vim.env.REX_BLOCK
      end
    end,
    config = true,
  },
}
