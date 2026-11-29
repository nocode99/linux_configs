.PHONY: install preview status

# everything is declared in dotfiles/.config/mise/config.toml
install:
	mise bootstrap

preview:
	mise bootstrap --dry-run

status:
	mise bootstrap status
