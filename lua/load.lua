local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    --{ "nvim-lualine/lualine.nvim" },
    --{ "itchyny/vim-gitbranch" },
    --{ "ellisonleao/gruvbox.nvim" },
    --{ "xiyaowong/transparent.nvim" },
    --{ "lukas-reineke/virt-column.nvim" },
    --{ "yamatsum/nvim-cursorline" },
    --{ "sphamba/smear-cursor.nvim" },
    --{ "mihovilrak/scroll.nvim" },
    --{ "smoka7/hop.nvim" },
    --{ "rmagatti/goto-preview" },
    --{ "stevearc/aerial.nvim" },
    --{ "rmagatti/auto-session" },
    --{ "nvim-lua/plenary.nvim" },
    --{
    --  "nvim-telescope/telescope.nvim",
    --  dependencies = { "nvim-lua/plenary.nvim" },
    --},
    --{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    --{ "nvim-telescope/telescope-file-browser.nvim" },
    --{ "nvim-telescope/telescope-ui-select.nvim" },
    --{
    --  "nvim-treesitter/nvim-treesitter",
    --  branch = "main",
    --  build = ":TSUpdate",
    --},
    --{
    --  "Bekaboo/dropbar.nvim",
    --  dependencies = {
    --    "nvim-telescope/telescope-fzf-native.nvim",
    --    build = "make"
    --  },
    --  config = function()
    --    local dropbar_api = require('dropbar.api')
    --    vim.keymap.set('n', '<Leader>;', dropbar_api.pick, { desc = 'Pick symbols in winbar' })
    --    vim.keymap.set('n', '[;', dropbar_api.goto_context_start, { desc = 'Go to start of current context' })
    --    vim.keymap.set('n', '];', dropbar_api.select_next_context, { desc = 'Select next context' })
    --  end
    --},
    { "HiPhish/rainbow-delimiters.nvim" },
    --{ "m-demare/hlargs.nvim" },
    --{ "echasnovski/mini.indentscope" },
    --{ "neovim/nvim-lspconfig" },
    --{ "Saghen/blink.cmp", version = "v1.*" },
    --{ "dchinmay2/clangd_extensions.nvim" },
    --{ "folke/trouble.nvim" },
    --{ "lewis6991/gitsigns.nvim" },
    --{ "FabijanZulj/blame.nvim" },
    --{ "CoreyKaylor/diffbandit.nvim" },

    --{ "windwp/nvim-autopairs" },
    --{ "kylechui/nvim-surround" },
    --{ "numtostr/comment.nvim" },
    --{ "folke/todo-comments.nvim" },
    --{ "nemanjamalesija/smart-paste.nvim" },
    --{ "chrisgrieser/nvim-recorder" },
    --{ "NMAC427/guess-indent.nvim" },
    --{
    --  "iamcco/markdown-preview.nvim",
    --  build = "cd app && npx --yes yarn install",
    --},
    --{ "brianhuster/live-preview.nvim" },
    --{ "kevalin/mermaid.nvim" },
    --{ "etieppo/scaled_markdown.nvim" },
    --{ "Badhi/nvim-treesitter-cpp-tools" },
    { "mrcjkb/haskell-tools.nvim" },
    --{ "0xdeadf1sh/AssemblyForNeovim" },
    { "sheerun/vim-polyglot" },
    --{ "kiyoon/jupynium.nvim" },
    { "chaneyzorn/spellwand.nvim" },
    --{ "Skosulor/nibbler" },
    --{ "vgraman0/glinter" },
    --{ "blackhat-7/vellum.nvim" },
    --{ "oskarnurm/koda.nvim" },
    --{ "akinsho/toggleterm.nvim" },
    --{ "kevinhwang91/nvim-ufo", dependencies = { "kevinhwang91/promise-async" } },
    --{ "folke/snacks.nvim" },
    --{ "nvim-mini/mini.nvim" },
    --{ "olimorris/codecompanion.nvim" },
    --{ "ThePrimeagen/refactoring.nvim" },
    -- TODO: refactor all plugins init to this form
    { import = "plugins" },
  }
})
