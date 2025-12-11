# PXP Ministack Server Setup - Rails - Production Mode

[Previous Step](./environment.md) - Environment

The rails project will be running in production mode on the dev server. To do this we need to do a couple more things so that the project can run in production mode.

```bash
cd ~/[project name]
```

```bash
vim config/master.key
```

| File | Description |
| ----------- | ----------- |
| master.key | Get this from the local of the developer who initiated the project. |
| application.yml | If your project is using Figaro, you probably have an application.yml. Make sure that the production section of that yaml file is set up properly. |
| database.yml | Update the production section of this yaml to have the proper database credentials for the container. |
| storage.yml | Update the production section of this yaml to have the proper storage credentials. |

## Disable SSL

Since we have SSL already handled from Tailscale, we dont need Rails to force the SSL. On your local go to ```config/environments/production.rb```. And look for this line:

```config.force_ssl = true```

Change it to

```config.force_ssl = false```

## Assume SSL

Uncomment this line

```config.assume_ssl = true```

For more information [read this](https://guides.rubyonrails.org/configuring.html#config-assume-ssl)

## Assets Compile

Also change this line:

```config.assets.compile = false```

And change it to

```config.assets.compile = true```

## Push changes to the repo

```bash
git add .
git commit -m "production conf changes"
git push origin dev
```

<br><br>

[Next Step](build_the_container.md) - Build the container

 
<br><br>

## Troubleshooting

### Missing master.key

You will need to reset a new .enc file on your local and push it up to your server.

```bash
cd ~/[your project]
```

```bash
rm config/credentials.yml.enc
docker compose run --rm -e EDITOR=nano web rails credentials:edit
cd config/
```
The new files might be owned by root on your local, so you will need to change that.

```bash
sudo chown [your user] credentials.yml.enc
```
```bash
sudo chown [your user] master.key
```
```bash
sudo chgrp [your user] credentials.yml.enc
```
```bash
sudo chgrp [your user] master.key
```

Then push it:

```bash
git add .
git commit -m "changed enc key"
git push origin dev
```

Then on the server:

```bash
git pull origin dev
```

You should now be ready for production mode encryption


