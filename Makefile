current_dir=$(shell pwd)
nvim_config=$(HOME)/.config/nvim
nvim_config_source=$(current_dir)/nvim

.PHONY: install-nvim init-nvim git-config clean-git-config mise-config clean-mise-config test

###################################
#####           test          #####
###################################

test:
	bats test

###################################
#####           vim           #####
###################################

install-nvim: $(HOME)/.config
	@if [ -L "$(nvim_config)" ] && [ "$$(readlink "$(nvim_config)")" = "$(nvim_config_source)" ]; then \
		:; \
	else \
		rm -rf "$(nvim_config)"; \
		ln -s "$(nvim_config_source)" "$(nvim_config)"; \
	fi

init-nvim: install-nvim
	nvim --headless '+qall'

install-vim:
	ln -sf $(current_dir)/.vimrc $(HOME)/.vimrc

install-brew:
	brew bundle

clean-brew:
	brew bundle cleanup

install-apt:
	sudo apt-get update
	xargs -a Aptfile sudo apt-get install -y

install-config: $(HOME)/.config/peco git-config mise-config

clean: clean-vim clean-nvim clean-git-config clean-mise-config

clean-vim:
	rm -f $(HOME)/.vimrc

clean-nvim:
	rm -rf $(HOME)/.config/nvim

$(HOME)/.config/peco: $(HOME)/.config
	rm -rf $@
	cp -rf ./config/peco $@

$(HOME)/.config:
	mkdir -p $@

###################################
#####           zsh           #####
###################################

clean-zsh:
	rm -f $(HOME)/.zcompdump

install-zsh: $(HOME)/.zshrc $(HOME)/.env.op
	if command -v brew > /dev/null; then \
		chmod go-w "$$(brew --prefix)/share"; \
		chmod -R go-w "$$(brew --prefix)/share/zsh"; \
	fi

$(HOME)/.zshrc: $(current_dir)/.zshrc
	ln -sf $< $@

$(HOME)/.env.op:
	cp $(current_dir)/config/op/env.template $@
	chmod 600 $@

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

###################################
#####           mise          #####
###################################

mise-config: $(HOME)/.config
	mkdir -p $(HOME)/.config/mise
	ln -sf $(current_dir)/config/mise/config.toml $(HOME)/.config/mise/config.toml

clean-mise-config:
	rm -f $(HOME)/.config/mise/config.toml
