# PXP Ministack Server Setup - Rails - Pipeline

[Previous Step](./test.md) - Test

Now that the container has been deployed and is running. You will want to be able to push updates to the dev server. We're going to do this using another action on Github to push updates to the server when a PR has merged to the dev branch.

First, we need to create a deploy script that will be triggered by the GitHub action we are about to create. Make sure you are still shelled into the desitnation server and from the ```/home/ubuntu``` directory you should see a ```deploy_scripts``` folder. If not, you will need to make one.

```bash
cd ~/
mkdir deploy_scripts
```

Now you can create your deploy script for the project.

```bash
cd deploy_scripts
```

```bash
vim [script name].sh
```

```bash
#!/bin/bash                    

cd ~/[project name]

eval $(ssh-agent -s)
ssh-add ~/.ssh/[your custome ssh key]
ssh -T git@github.com
git pull origin dev

docker compose down
docker compose -f docker-compose.yml -f docker-compose.dev.yml run web rake db:migrate
docker compose -f docker-compose.yml -f docker-compose.dev.yml up -d --build
docker system prune -f
```

Pay attention to how we had to fix the permissions by updating the auth agent again from our script. Im still learning why, but I think it is because technically we are shelled in via a proxy and the tty session does not have this auth agent? 

Make sure that the script is executable.

```bash
chmod 777 [script name].sh
```

On your local in your dev branch and edit the tailscale.yml you made earlier to look like below. All you are changing are the last 2 tasks after the tailscale action completes.

> :exclamation: IMPORTANT: Be sure to change the script name at the bottom. 

### tailscale.yml
```yaml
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

### WTF going on here ^

I'll try to unscramble your brain on whats about to happen with this... When you update the dev branch, this action will be triggered. And the first thing it will do is create a new Ubuntu machine on our Tailscale network. This is why it needs the Device:Core and Auth Keys both set to write. 

You can verify this by watching the machine list when you run this. You will notice it has a github name and that that it is tagged with the ```tag:webserver``` tag, and that it has an ephemeral key. You might also notice that the new machine is gone very quickly.

This is a really elegant solution because it allows us to create a new machine on the fly that has permissions to ```tag:webserver``` and it assigns itself an ephemeral auth key and then removes itself when the job is done. 

Before this temp machine can SSH, it needs a key. The next section for ```Add SSH Key for GitHub``` takes our private SSH key we generated for our project earler and added into our secrets as ```SSH_PRIVATE_KEY``` and uses that as the key so we can SSH back into the remote destination server.

Lastly, this new temp machine is going to attempt an SSH connection to the actual device. Once the SSH handshake is confirmed, the job then attempts to run the executable deploy script for the project. 

And the best part is when the job is completed, the new machine cleans up after itself by shutting down and disconnecting.

### But why dont you just run the git commands here in the action?

I tried... (93 times). The conclusion I came to is that for some reason I dont know yet, the permissions dont work the same from the action as they do from an executable script on the server. Maybe at somepoint in the future I'll have an answer for this and we can get rid of our deploy scripts.


## Push to dev

```bash
git add .
git commit -m "Added deploy function"
git push origin dev
```

## Success

<img src="../../assets/action_success.png" alt="image" width="650"/>

If everything was set up right, you should see the action trigger and the site get updated on your next merge to the dev branch. Do yourself a favor and dont ask your self if it was faster than just manually pulling the repo and rebuilding the container on the server... Cause its not.


<br><br>

[Next Step](./troubleshooting.md) - Troubleshooting
