# PXP Ministack Local Setup - Install Jekyll on Ubuntu

To get started creating a Jekyll site on your Ubuntu machine, follow the steps below.

### Install on Ubuntu

Get the pre-requisites

```bash
sudo apt-get install ruby-full build-essential zlib1g-dev
```

Set up your local variables

```bash
echo '# Install Ruby Gems to ~/gems' >> ~/.bashrc
echo 'export GEM_HOME="$HOME/gems"' >> ~/.bashrc
echo 'export PATH="$HOME/gems/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

Install

```bash
gem install jekyll bundler
```

<br>

[Back to Jekyll Guide](../readme.md)

<br>