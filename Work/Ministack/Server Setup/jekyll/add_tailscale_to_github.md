# PXP Ministack Server Setup - Jekyll Add Tailscale to GitHub

[Previous Step](./setup_permissions.md) - Setup Permissions

On your local make sure you have the code checked out and that you are on the dev branch.

```bash
git clone [repo]
```

```bash
cd [repo]
```

```bash
git checkout dev
```

```bash
mkdir .github
cd .github
mkdir workflows
cd workflows
vim tailscale.yml
```

### tailscale.yml

```yml
name: Tailscale
                               
on:
  workflow_dispatch:
  push:                        
    branches:
      - main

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
          tags: tag:webserver

      - name: check for hello.ts.net in netmap
        run:
          tailscale status | grep -q hello
```

Then push the code in the dev branch.

```bash
git add .
git commit -m "Added Tailscale"
git push origin dev
```

<br><br>


[Next step](./add_oauth_keys.md) - Add OAuth Keys
