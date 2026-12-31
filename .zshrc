typeset -U path PATH fpath FPATH
[ -x /opt/homebrew/bin/brew ] && eval "$(/opt/homebrew/bin/brew shellenv zsh)"

setopt auto_pushd
setopt auto_cd
setopt auto_list
setopt auto_menu
setopt correct
setopt cdable_vars
setopt extended_history
setopt hist_ignore_dups
setopt no_beep
setopt nolistbeep
setopt print_eight_bit
setopt print_exit_value
setopt pushd_ignore_dups
source ~/dotfiles/zshrcfiles/zshrc.alias
source ~/dotfiles/zshrcfiles/zshrc.completion
source ~/dotfiles/zshrcfiles/zshrc.bindkey
source ~/dotfiles/zshrcfiles/zshrc.prompt
source ~/dotfiles/zshrcfiles/zshrc.func

export HISTFILE=${HOME}/.zsh_history
export HISTSIZE=100000
export SAVEHIST=100000
export WORDCHARS='*?.[]~&;!#$%^(){}<>+'
export CLICOLOR=1
export LSCOLORS=CxGxcxdxCxegedabagacad
export EDITOR=vim
[ -f ${HOME}/.zshrc.local ] && source ${HOME}/.zshrc.local
(( $+commands[mise] )) && eval "$(mise activate zsh)"
for highlighter in {$HOMEBREW_PREFIX,/usr}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh; do
    if [ -r $highlighter ]; then
        source $highlighter
        break
    fi
done
unset highlighter
