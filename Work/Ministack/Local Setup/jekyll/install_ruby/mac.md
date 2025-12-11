# PXP Ministack Local Setup - Install Jekyll on Mac

To get started creating a Jekyll site on your Mac, follow the steps below.


### Install on a Mac

Install HomeBrew

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Install chruby

```bash
brew install chruby ruby-install
```

Install ruby version

```bash
ruby-install ruby 3.2.2
```

Set your system to look for chruby

```bash
echo "source $(brew --prefix)/opt/chruby/share/chruby/chruby.sh" >> ~/.zshrc
echo "source $(brew --prefix)/opt/chruby/share/chruby/auto.sh" >> ~/.zshrc
echo "chruby ruby-3.4.1" >> ~/.zshrc # run 'chruby' to see actual version
```

Confirm

```bash
ruby -v
```

Install Jekyll

```bash
gem install jekyll
```

<br>

[Back to Jekyll Guide](../readme.md)

<br>