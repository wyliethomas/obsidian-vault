# PXP Ministack Local Setup - Install Jekyll on Windows

To get started creating a Jekyll site on your Windows machine, follow the steps below.

### Install on Windows

Install the Ruby dev kit

```bash
https://rubyinstaller.org/downloads/
```

On the last step of the installation run this:

```bash
ridk install
```

From the options choose:

```bash
MSYS2 and MINGW development toolchain
```

Open a new command prompt so the PATH variable is set and run this:

```bash
gem install jekyll bundler
```

Confirm

```bash
jekyll -v
```

<br>

[Back to Jekyll Guide](../readme.md)

<br>