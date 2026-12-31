current_dir=$(shell pwd)
nvim_config=$(HOME)/.config/nvim
nvim_config_source=$(current_dir)/.vim

.PHONY: install-nvim init-nvim git-config clean-git-config test

###################################
#####           test          #####
###################################

test:
	bats test

###################################
#####           vim           #####
###################################

install-ideavim: $(HOME)/.ideavimrc

install-nvim: $(HOME)/.config
	@if [ -L "$(nvim_config)" ] && [ "$$(readlink "$(nvim_config)")" = "$(nvim_config_source)" ]; then \
		:; \
	else \
		rm -rf "$(nvim_config)"; \
		ln -s "$(nvim_config_source)" "$(nvim_config)"; \
	fi

init-nvim: install-nvim
	nvim --headless '+call dein#install()' '+qall'

install-vim: clean-vim
	ln -sf $(current_dir)/.vim $(HOME)/.vim
	ln -sf $(current_dir)/.vimrc $(HOME)/.vimrc

install-brew:
	brew bundle

clean-brew:
	brew bundle cleanup

install-config: $(HOME)/.config/peco git-config

clean: clean-vim clean-nvim clean-git-config

clean-vim:
	rm -rf $(HOME)/.vim

clean-nvim:
	rm -rf $(HOME)/.config/nvim

$(HOME)/.ideavimrc: $(current_dir)/ideavimrc
	ln -sf $< $@

$(HOME)/.config/peco: $(HOME)/.config
	rm -rf $@
	cp -rf ./config/peco $@

$(HOME)/.config:
	mkdir -p $@

###################################
#####           zsh           #####
###################################

zdirs=$(HOME)/.zfunc \
	  $(HOME)/.zsh.d

clean-zsh:
	rm -rf $(zdirs)
	rm -f $(HOME)/.zcompdump

install-zsh: $(HOME)/.zshrc \
	$(HOME)/.zfunc/_docker
	chmod go-w "$$(brew --prefix)/share"

$(HOME)/.zshrc: $(current_dir)/.zshrc
	ln -sf $< $@

$(HOME)/.zfunc/_docker: $(HOME)/.zfunc
	curl -L https://raw.github.com/felixr/docker-zsh-completion/master/_docker > $@

$(zdirs):
	mkdir -p $@

###################################
#####           bash           ####
###################################

install-bash: $(HOME)/.bashrc

$(HOME)/.bashrc: $(current_dir)/bashrc
	cp -f $< $@

###################################
#####           git           #####
###################################

git-config: $(HOME)/.config $(HOME)/.gitconfig
	mkdir -p $(HOME)/.config/git
	ln -sf $(current_dir)/config/git/config $(HOME)/.config/git/config
	ln -sf $(current_dir)/config/git/ignore $(HOME)/.config/git/ignore

clean-git-config:
	rm -f $(HOME)/.config/git/config
	rm -f $(HOME)/.config/git/ignore

$(HOME)/.gitconfig:
	touch $@
