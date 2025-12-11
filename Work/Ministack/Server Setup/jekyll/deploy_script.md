# PXP Ministack Server Setup - Jekyll Deploy Script

[Previous Step](./clone_the_project.md) - Clone the project

First, we need to create a deploy script that will be triggered by the GitHub action we are about to create. Make sure you are still shelled into the desitnation server and from the ```/home/ubuntu``` directory you should see a ```deploy_scripts``` folder. If not, you will need to make one.

```bash
cd ~/
```

If there isnt one, make a directory

```bash
mkdir deploy_scripts
```

```bash
cd deploy_scripts
```

Now you can create your deploy script for the project.

```bash
vim [script name].sh
```

You will need to change:

- project name
- name of private key

```bash
#!/bin/bash                    

cd ~/[project name]

export PATH="/home/ubuntu/gems/bin:$PATH"

eval $(ssh-agent -s)
ssh-add ~/.ssh/[name of private key]
ssh -T git@github.com
git pull origin dev

bundle config set --local path 'vendor/bundle'
bundle install

bundle exec jekyll build
```

Pay attention to how we had to fix the permissions by updating the auth agent again from our script. Im still learning why, but I think it is because technically we are shelled in via a proxy and the tty session does not have this auth agent? 

Make sure that the script is executable.

```bash
chmod 777 [script name].sh
```

<br><br>

[Next Step](./pipeline.md) - Pipeline
