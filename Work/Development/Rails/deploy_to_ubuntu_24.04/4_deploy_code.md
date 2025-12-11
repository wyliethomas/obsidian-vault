# Deploy Code

Previous Step - [Create Database](./3_create_database/README.md)

Clone down your repo to the server, set up project config files, and then continue with the next steps.

## _On the server_
cd to your project directory (`/home/ubuntu/[PROJECT_NAME]`) and run `bundle install`

### Migrate database
Make sure the production database name in `config/database.yml` matches the database name you created earlier. 

If you're not sure you can get the database name by running the following command:
```bash
psql -U ubuntu -l
```

Migrate
```bash
RAILS_ENV=production rails db:migrate
```

### Install cert
#### 1. Fix nginx permissions
```bash
vim /etc/nginx/nginx.conf
```

Change the `user www-data;` line to `user ubuntu;`

Restart nginx
```bash
sudo service nginx reload
```
#### 2. Set up certbot
```bash
sudo snap install --classic certbot
sudo ln -s /snap/bin/certbot /usr/bin/certbot
sudo certbot --nginx
```



### Create a deploy key
```bash
cd ~/.ssh
ssh-keygen -t rsa -b 4096 -C "github-deploy" -f github_action_key
cat github_action_key.pub >> ~/.ssh/authorized_keys
cat github_action_key
```

Copy the key for the next step.

_Note: In the future, we want to restrict the SSH key to deploy only. This only gives the key permission to run the script, but doesn't allow full ssh access._

## _On Github_
In the repo, go to Settings > Secrets and variables > Actions and add the following secrets:

| Secret | Value |
|--------|-------|
| `EC2_SSH_KEY` | The private key you just created on the server (contents of `github_action_key`) |
| `EC2_HOST` | The public IP address of the server |
| `EC2_USER` | The user that owns the private key (probably `ubuntu`) |


## _On your local_
```bash
mkdir -p .github/workflows
vim .github/workflows/deploy.yml
```

<br>

Paste this into `.github/workflows/deploy.yml`, updating  `[PROJECT_NAME]` to match the name of your project directory.
```yml
name: Deploy Rails App to EC2 with Passenger

on:
  push:
    branches:
      - main

jobs:
  deploy:
    name: Deploy on Merge to Main
    runs-on: ubuntu-latest

    steps:
      - name: Checkout Code
        uses: actions/checkout@v4

      - name: Set up SSH
        run: |
          mkdir -p ~/.ssh
          echo "${{ secrets.EC2_SSH_KEY }}" > ~/.ssh/id_rsa
          chmod 600 ~/.ssh/id_rsa
          ssh-keyscan -H ${{ secrets.EC2_HOST }} >> ~/.ssh/known_hosts

      - name: Deploy Code via SSH
        run: |
          ssh ${{ secrets.EC2_USER }}@${{ secrets.EC2_HOST }} << 'EOF'
            set -e

            cd /home/ubuntu/[PROJECT_NAME]  # adjust path as needed

            echo "Pulling latest code..."
            git pull origin main


            echo "Setting up bundler"
            export HOME=/home/ubuntu
            export PATH="$HOME/.rbenv/bin:$PATH"
            eval "$(rbenv init - bash)"
            cd /home/ubuntu/burgess-vault_2025


            echo "Installing Ruby gems..."
            bundle install --deployment --without development test

            echo "Running DB migrations..."
            RAILS_ENV=production bundle exec rake db:migrate

            echo "Precompiling assets..."
            RAILS_ENV=production bundle exec rake assets:precompile

            echo "Restarting Passenger..."
            touch tmp/restart.txt

            echo "Deploy complete!"
          EOF

```

Commit and merge the new file up to main. You should see an Action job begin in the Actions tab. If it fails, it will tell you why.