for _, shared in ipairs({ 'common', 'syntax' }) do
  vim.cmd.source('$HOME/dotfiles/vimrcfiles/' .. shared .. '.vim')
end

require('plugins')
vim.cmd.source('$HOME/dotfiles/vimrcfiles/colors.vim')

require('completion')
require('language_servers')
require('format_on_save')
require('search')
