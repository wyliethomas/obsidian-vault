# PXP Ministack Local Setup - New Jekyll Project

[Previous: Step 1: Install Ruby](./readme.md)

To start a new Jekyll project, you should have Ruby and Bundler already installed on your machine. 


## Step 2: Build a new project

```bash
jekyll new [project name]
```

```bash
cd [project name]
```

### Update the config

Because you are intending to run this on the Ministack server, you will need to set the Base URL in ```config.yml```. For example, if the site name is ```pxp``` you will want to have the Base URL set to ```pxp```.

NOTE: ```baseurl``` == ```funnel_path```

```bash
vim ~/[project]/_config.yml
```

Edit the ```baseurl```

```bash
"/[funnel-path]"
```

<img src="../../assets/jekyll_funnel_path.png" alt="image" width="550"/>

```bash
jekyll build
```
<br>

## First commit

Go ahead and get your initial commit to the github repo out of the way now.

```bash
git add .
git commit -m "initial commit"
```

```bash
git push origin [branch]
```
<br>

## Notify the admin

Before you can deploy your site to the dev server, the admin will need to initialize your server space. This would be a good point to contact the admin and let them know what your ```funnel_path``` is.

You can send a simple Slack message like this:

```bash
Hi, I have my new Jekyll project up and running on my local. The funnel path I need set up is [funnel_path]. Thank you!
```

[Next step](./3_preview_on_local.md), you will want to be able to preview your new project in a browser.

<br>
