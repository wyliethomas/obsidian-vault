# Setting up optimized Jekyll project init script
In this walkthrough, you will download the Jekyll seed file and set it up on your local machine as a bash alias. This will allow you to run the script from anywhere on your machine.

| Table of Contents |
|-------------------|
| [How it works](#how-it-works) |
| [1. Download the jekyll seed](#1-download-the-jekyll-seed) |
| [2. Prepare the script](#2-prepare-the-script) |
| [3. Usage](#3-usage) |

## How it works
**The script will create a project directory for you.** 

It also:
+ Generates a new Jekyll project
+ Adds the important directories <small>_(`_layouts`, `_includes`, `assets`, etc)_</small>
+ Sets up a main layout, header/footer includes, and updates the index file to use the main layout
+ Makes a handful of config adjustments that we make every time <small>_(`index.markdown` -> `index.html`, etc)_</small>
+ Configures 3 optimization plugins (described below).

### Optimized from the start
#### CSS Minifier
This script includes a css minifier plugin <small>_(`_plugins/css_minifier.rb`)_</small> that runs at build time with no additional configuration required. 

It will minify all `.css` files in the `assets/css` directory. You can reference your stylesheet paths as normal.

#### SEO
The script also includes the `jekyll-seo-tag` and `jekyll-sitemap` plugins as a starting point for Search Engine Optimization. You can read more about how those are set up [here](../seo.md). 

They both run at build-time and will not negatively impact your site's performance.

<br>

## 1. Download the jekyll seed
You can download the zip file [here](./assets/jekyll_seed.zip).

Store it in `~/.bash_scripts/` and unzip the file.

> 💡 _**Why a zip file and not just one script?**_ <br>
> The CSS Minifier plugin has a lot of regex. It's easier (and safer) to copy the plugin file from the `assets` directory into the project rather than try to echo it into the project and escape all of the regex characters in the echo string. 


<br>

## 2. Prepare the script
1. Set up bash alias
```bash
echo "alias jekyll-seed=\"bash ~/.bash_scripts/jekyll_seed/jekyll_seed.sh\"" >> ~/.bashrc
source ~/.bashrc
```

2. Make sure the script is executable
```bash
chmod 700 ~/.bash_scripts/jekyll_seed/jekyll_seed.sh
```

<br>

## 3. Usage
Now you can run the `jekyll-seed` command from anywhere on your machine. Ex:

```bash
jekyll-seed [project name]
```

Only one argument is allowed - the project name. This will be the name of your directory and the temporary `url` in `_config.yml`.

<br>

[How it works](#how-it-works)