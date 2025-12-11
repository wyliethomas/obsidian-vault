# PXP Ministack Server Setup - Jekyll Pipeline

[Previous Step](./deploy_script.md) - Deploy Script

Go back to your ```LOCAL``` and create a new workflow file. You should be on your local and in the ```dev``` branch.

```bash
cd [project name]
```

```bash
git checkout dev
cd .github/workflows
vim deploy-dev.yml
```

Add the following but make sure you CHANGE THE NAME OF THE SCRIPT.

```yml
name: Deploy to Dev Server     
                               
on:
  push:
    branches:                  
      - dev

jobs:
  deploy:
    runs-on: ubuntu-latest     
    
    steps:
      - name: Checkout repository       
        uses: actions/checkout@v3       
        with:
          fetch-depth: 1       
      
      - name: Tailscale Action 
        uses: tailscale/github-action@v3
        with:                  
          oauth-client-id: ${{ secrets.TS_OAUTH_CLIENT_ID }}
          oauth-secret: ${{ secrets.TS_OAUTH_SECRET }}
          tags: tag:webserver  

      - name: Add SSH Key for GitHub    
        run: |                 
          mkdir -p ~/.ssh      
          echo "${{ secrets.SSH_PRIVATE_KEY }}" > ~/.ssh/id_rsa
          chmod 600 ~/.ssh/id_rsa         
          ssh-keyscan github.com >> ~/.ssh/known_hosts                                                                                                             
  
      - name: Run deploy script on remote
        run: |                 
          ssh -i ~/.ssh/id_rsa -o StrictHostKeyChecking=no ${{ secrets.SSH_USER }}@${{ secrets.TS_HOST }} << 'EOF'                                                                  
            cd /home/${{ secrets.SSH_USER }}/deploy_scripts || exit 1
            ./[script name].sh
          EOF
```

Push your update to GitHub

```bash
git add .
git commit -m "Added deploy script"
git push origin dev
```

<br><br>

[Next Step](./test_the_pipeline.md) - Test the pipeline
