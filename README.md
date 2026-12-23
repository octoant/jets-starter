# jets-starter

Starter template for [jets.nvim](https://github.com/octoant/jets.nvim) — a JetBrains-inspired Neovim distribution for
backend development and agentic coding.

## Install

Back up your current config:

```sh
mv ~/.config/nvim{,.bak}
mv ~/.local/share/nvim{,.bak}
mv ~/.local/state/nvim{,.bak}
mv ~/.cache/nvim{,.bak}
```

Clone the starter and drop its git history, so the config is yours:

```sh
git clone https://github.com/octoant/jets-starter ~/.config/nvim
rm -rf ~/.config/nvim/.git
nvim
```

Or click **Use this template** on GitHub to get your own repository.

To try it without touching your config:

```sh
git clone https://github.com/octoant/jets-starter ~/.config/jets
NVIM_APPNAME=jets nvim
```

## License

[MIT-0](LICENSE): copy, change and share it without any conditions.
