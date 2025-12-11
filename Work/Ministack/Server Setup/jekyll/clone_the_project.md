# PXP Ministack Server Setup - Jekyll Clone the project

[Previous Step](./secrets_and_variables.md) - Secrets and Variables

From the Ministack server you are now ready to clone the project to the server and get it ready for deployment.

```bash
cd ~/
```

```bash
git clone [project repo]
```

If you did everything right, you will see the project begin its download. If you get a permission error, you will need to go back and re-trace your steps.

Next is an important step for the GitHub action to work that you will create in just a few minutes. We need to allow git permissions for this directory.

```bash
git config --global --add safe.directory /home/ubuntu/[project name]
```

And finally make sure that you have the project running in the ```dev``` branch.

```bash
cd ~[project name]
```

```bash
git checkout dev
```

Now you can run the bundler.

```bash
bundle config set --local path 'vendor/bundle'
bundle install
```

<br><br>

[Next Step](./deploy_script.md) - Create a deploy script
