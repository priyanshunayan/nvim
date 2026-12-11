-- Add your own plugin specs here, or create more files in this folder.
-- See https://lazyvim.github.io/configuration/plugins
return {
  -- Turn off LSP inlay hints (inline type and parameter hints) everywhere.
  -- Toggle them back on for one session with <leader>uh.
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = { enabled = false },
    },
  },
}
