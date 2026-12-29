-- C# via Microsoft's Roslyn language server.
-- Needs: Neovim >= 0.12, .NET 10 SDK,
--   dotnet tool install -g roslyn-language-server --prerelease
--   :MasonInstall tree-sitter-cli  (>= 0.26.1, for nvim-treesitter)
local sep = vim.fn.has("win32") == 1 and ";" or ":"
vim.env.PATH = vim.env.PATH .. sep .. vim.fs.joinpath(vim.uv.os_homedir(), ".dotnet", "tools")

return {
  {
    "seblyng/roslyn.nvim",
    opts = {},
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      table.insert(opts.ensure_installed, "c_sharp")
    end,
  },
}
