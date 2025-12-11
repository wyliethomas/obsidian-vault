# PXP MiniStack - How to set up new project on a server

You are attempting to connect a github repo to a private server on a private VPN. Here are the steps you will need to follow to get this connection working for a new project on one of our ministack servers.

If you are looking for documentation on how to initialize a project on your local, go [here](./local_setup) instead.

1. [Server](#server)
2. [Github](#github)
3. [Tailscale](#tailscale)
3. [Testing](#testing)


## Server

Because github doesnt allow a pub key to be used on multiple repos, you will 
need to create a new ssh key that can be added to the github repo.

```cd ~/.ssh```

```ssh-keygen -f [custom-name].key```

```cat [custom name].key.pub```

Copy and paste the **public key** to the repo deploy keys in settings of the repo in Github.

The permissions of the new key should be ```600```.

```chmod 600 ~/.ssh/[custom name].key```

```chmod 600 ~/.ssh/[custom name].key.pub```

Next, you will need to make sure the new key is added to the Authentication Agent on the Ubuntu server.

`eval "$(ssh-agent)"`

```ssh-add ~/.ssh/[custom name].key```


<br><br>

## Github

Next, you will need to create an action as part of the workflow of the repo. This is how Tailscale will be able to access the server directly via SSH. In the repo click the ```action``` tab and create a new workflow. You can name it whatever you want. I name this action ```tailscale.yml```. Put this info in the file:

```
name: tailscale

on:
  workflow_dispatch:
  push:
    branches:
      - staging
  pull_request:
    branches:
      - '*'

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Check out code
        uses: actions/checkout@v4

      - name: Tailscale Action
        uses: tailscale/github-action@v3
        with:
          oauth-client-id: ${{ secrets.TS_OAUTH_CLIENT_ID }}
          oauth-secret: ${{ secrets.TS_OAUTH_SECRET }}
          tags: tag:ci

      - name: check for hello.ts.net in netmap
        run:
          tailscale status | grep -q hello
```


You need to do one more thing. Add the tailscale 

<br><br>

## Tailscale

You need to set up an OAuth key in Tailscale. You can generate this by going to the Tailscale admin, click on settings and on the left, click ```OAuth clients```. Then click ```Generate OAuth client```. 

Give the OAuth client a descriptive name and make sure that you have ```Read``` selected for ```Auth Keys```. 

Then save it to generate the tokens. 

The last step is to add the OAuth keys to the .env for github. To do this you will need to go to github and open the repo. Click on settings and in the security section you will see a link for ```Secrets and variables```. Open that and click ```Actions```.

You want to create 2 new repository secrets. The first one you will name ```TS_OAUTH_CLIENT_ID```. Paste in the client_id that you got from Tailscale. Then make a second one called ```TS_OAUTH_SECRET```. And paste in the secret from Tailscale.


<br><br>

## Testing

Everything should be in place and ready to test. SSH into the server and say:

```ssh -T git@github.com```

You should get a success message back from github. If you get a permission denied you will need to re-trace your steps to make sure that you have all the pieces in place and try again.

Once you get a success message, you can say:

``` git clone [your repo]```

With your repo connected to the Tailscale server, you are ready to finish the configuration and deploy methods for the project.

Checkout the deployment documentation for more help on how to deploy projects to the ministack.






