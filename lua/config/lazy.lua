local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local out = vim.fn.system {
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    "https://github.com/folke/lazy.nvim.git",
    lazypath,
  }
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("lazy").setup({
  spec = {
    -- jets.nvim and its default plugins
    { "octoant/jets.nvim", import = "jets.plugins" },
    -- optional jets plugins, uncomment what you need { import = "jets.plugins.tools.mason" },
    -- your own plugins: every file in lua/plugins/
    { import = "plugins" },
  },
  dev = {
    path = "~/Projects/personal",
    patterns = { "octoant" },
    fallback = true,
  },
  change_detection = {
		notify = false,
	},
})
