local function github(repository)
  return 'https://github.com/' .. repository
end

vim.pack.add({
  github('tomasr/molokai'),
  github('preservim/nerdtree'),
  github('preservim/vim-indent-guides'),
  github('previm/previm'),
  github('tyru/open-browser.vim'),
  github('hashivim/vim-terraform'),
  github('neovim/nvim-lspconfig'),
  github('stevearc/conform.nvim'),
  github('ibhagwan/fzf-lua'),
}, { confirm = false })
