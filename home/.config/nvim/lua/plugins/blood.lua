-- Blood language support: filetype, tree-sitter highlighting, and `blood lsp`.
-- Setup follows editors/nvim/README.md in https://github.com/anomalyco/blood.

vim.filetype.add({ extension = { blood = "blood" } })

vim.api.nvim_create_autocmd("FileType", {
  pattern = "blood",
  callback = function()
    vim.bo.commentstring = "// %s"
  end,
})

vim.lsp.config("blood", {
  cmd = { "blood", "lsp" },
  filetypes = { "blood" },
  root_dir = function(bufnr, on_dir)
    local name = vim.api.nvim_buf_get_name(bufnr)
    local root = vim.fs.root(name, "workspace.blood")
      or vim.fs.root(name, "package.blood")
      or vim.fs.root(name, ".git")
    if root then
      on_dir(root)
    end
  end,
})
vim.lsp.enable("blood")

return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.api.nvim_create_autocmd("User", {
        pattern = "TSUpdate",
        callback = function()
          require("nvim-treesitter.parsers").blood = {
            install_info = {
              url = "https://github.com/anomalyco/tree-sitter-blood",
              queries = "queries",
            },
          }
        end,
      })
      opts.ensure_installed = opts.ensure_installed or {}
      table.insert(opts.ensure_installed, "blood")
    end,
  },
}
