# PXP Ministack Server - Rails - New workflow

[Previous Step](./readme.md) - Introduction

The repo should have been set up for the developer and they have already pushed their code in to the repo.

## Get the project on your local

Clone the project to your local.

```bash
git clone [repo url]
```

```bash
cd [dir name]
```

```bash
git checkout dev
```

*You should be on the dev branch*


## Create an Action

Create a new directory for the workflows.

```bash
mkdir .github
cd .github
mkdir workflows
cd workflows
```

### Create the file

```bash
vim tailscale.yml
```

### tailscale.yml

```yml
name: tailscale
                               
on:
  workflow_dispatch:
  push:                        
    branches:
      - main
      - dev                    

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
```

### Commit the change

```bash
git add .
git commit -m "Added tailscale"
git push origin dev
```

<br><br>

[Next Step](./deploy_keys.md) - Deploy Keys


