# Install Ruby

Previous - [Introduction](./README.md)

| Table of Contents |
|------------------|
| [Install Dependencies](#install-dependencies) |
| [Install Ruby](#install-ruby-1) |

## Install Dependencies
### 1. Add Node.js repository
```bash
curl -sL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
```

<br>

### 2. Add Yarn repository
Get the yarn public key, and save it as binary instead of ASCII (using the `gpg --dearmor` flag):
```bash
curl -fsSL https://dl.yarnpkg.com/debian/pubkey.gpg | gpg --dearmor | sudo tee /usr/share/keyrings/yarnkey.gpg > /dev/null
```

Add the key to your yarn sources list:
```bash
echo "deb [signed-by=/usr/share/keyrings/yarnkey.gpg] https://dl.yarnpkg.com/debian/ stable main" | sudo tee /etc/apt/sources.list.d/yarn.list
```

Add the redis repository:
```bash
sudo add-apt-repository ppa:chris-lea/redis-server
```

<br>

### 3. Refresh packages list with new repositories
```bash
sudo apt-get update
```

<br>

### 4. Install dependencies for compiling Ruby, Node.js, and Yarn
```bash
sudo apt-get install git-core curl zlib1g-dev build-essential libssl-dev libreadline-dev libyaml-dev libsqlite3-dev sqlite3 libxml2-dev libxslt1-dev libcurl4-openssl-dev software-properties-common libffi-dev dirmngr gnupg apt-transport-https ca-certificates redis-server redis-tools nodejs yarn
```

## Install Ruby
### 1. Install and configure rbenv
```bash
git clone https://github.com/rbenv/rbenv.git ~/.rbenv

echo 'export PATH="$HOME/.rbenv/bin:$PATH"' >> ~/.bashrc

echo 'eval "$(rbenv init -)"' >> ~/.bashrc

git clone https://github.com/rbenv/ruby-build.git ~/.rbenv/plugins/ruby-build

echo 'export PATH="$HOME/.rbenv/plugins/ruby-build/bin:$PATH"' >> ~/.bashrc

git clone https://github.com/rbenv/rbenv-vars.git ~/.rbenv/plugins/rbenv-vars

exec $SHELL
```

Replace `[RUBY_VERSION]` with the version of ruby you want to install.
```bash
rbenv install [RUBY_VERSION]
```

Set that ruby version as the global version for the server.
```bash
rbenv global [RUBY_VERSION]
```

Check to make sure it was installed correctly
```bash
ruby -v
```

<br>

### 2. Install Bundler
#### Option 1: Install the latest version of bundler
```bash
gem install bundler
```
#### Option 2: install a specific bundler version

(Replace `[BUNDLER_VERSION]` with the version of bundler you want to use. It should be declared in your `Gemfile.lock` file.)
```bash
gem install bundler -v [BUNDLER_VERSION]
```

#### Continue
Check to make sure the correct version was installed:
```bash
bundle -v
```

_Note: If it tells you bundle not found, run `rbenv rehash` and try again._

<br><br>

Next Step - [Configure Server](./2_configure_server.md)