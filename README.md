# Teleonomy Homebrew tap

The [Teleonomy CLI](https://github.com/teleonomy/teleonomy-cli) for macOS and Linux.

```sh
brew install teleonomy/tap/teleonomy
teleonomy config set api_url https://teleonomy.com
teleonomy login
```

Then create and open a machine:

```sh
teleonomy create dev
teleonomy ssh dev
```

Upgrade or remove it:

```sh
brew upgrade teleonomy
brew uninstall teleonomy
```

Next: the [quickstart](https://teleonomy.com/docs/?utm_source=github&utm_medium=referral&utm_campaign=readme&utm_content=homebrew-tap). Report a problem in [teleonomy-cli](https://github.com/teleonomy/teleonomy-cli/issues).
