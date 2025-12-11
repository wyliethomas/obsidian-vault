# PXP MiniStack Server Setup - New WordPress Project

You are attempting to set up a new WordPress site on a MiniStack server.

The ministack server designated for developing WordPress sites is `yosemite`.

**Table of Contents**

1. [Get to the server](#1-get-to-the-server)
2. [Create site files from seed](#2-create-site-files-from-seed)
3. [Update ENV](#3-update-env)
4. [Run the container](#4-run-the-container)
5. [Connect theme repo](#5-connect-theme-repo)
6. [Troubleshooting](#troubleshooting)

<br>

## 1. Get to the server
```bash
ssh ministack
```

```bash
ssh yosemite
```
<br>

## 2. Create site files from seed
In the `/home/ubuntu` directory, you'll find a seed file (called `wordpress_seed.tar.gz`).

Unzip the seed and rename the folder to your project name:
```bash
tar -xzvf wordpress_seed.tar.gz && mv wordpress_seed [project_name]
```

```bash
cd [project_name]
```

_Note: If the `wordpress_seed.tar.gz` file is missing, let an admin know and they'll make another one._

<br>

## 3. Update ENV


**_This is the only file you'll need to update in order for this to run correctly._**

*NOTE: Make sure this file is in your .gitignore file*

```
COMPOSE_PROJECT_NAME=[your project name]
                               
TS_AUTHKEY="[tskey you got from admin]"
TS_HOSTNAME="[project name]-[year]"
TS_PRIVACY=public

```

_Note: `TS_HOSTNAME` needs to be unique. Duplicate host names in tailscale will add a `-1` to the end of your subdomain._

<br>

## 4. Run the container

To start the container in the background:

```bash
docker compose up -d
```

To view the logs for the container:

```docker compose logs -f```

To stop the container:

``` docker compose stop```


<br>

### View in browser

```
https://[TS_HOSTNAME].tailf05e51.ts.net
```

_`TS_HOSTNAME` comes from your `.env` file._

<br>

## 5. Connect theme repo
An admin will need to connect the repo to the server. After that, you can just `git clone` like normal.

<br>

## Troubleshooting
### Error establishing database connection
If you're seeing this right after the first time you ran the container, it's most likely just because the first build is a bit slow. Try waiting a few minutes and see if it goes away.