# PXP Ministack Server Setup - Rails - Clone the project

[Previous Step](./secrets_and_variables.md) - Secrets & Variables

From the Ministack server you are now ready to clone the project to the server and get it ready for deployment.

```bash
cd ~/
```

```bash
git clone [project repo]
```

If you did everything right, you will see the project begin its download. 

If you get a permission error, try adding the SSH agent again:

1. `eval "$(ssh-agent)"`

2. `ssh-add ~/.ssh/[custom name]`

If that still doesn't work, you will need to go back and re-trace your steps.

Next is an important step for the GitHub action to work that you will create in just a few minutes. We need to allow git permissions for this directory.

```bash
git config --global --add safe.directory /home/ubuntu/[project name]
```

```bash
cd [project name]
```

And finally make sure that you have the project running in the ```dev``` branch.

```bash
git checkout dev
```

## Troubleshooting


### Checkout dev error

```error: pathspec 'dev' did not match any file(s) known to git```

Looks like the developer did not create a ```dev``` branch. From your local you can run this series of commands and try to checkout dev again.

```bash
git checkout -b staging origin/main
git push origin staging
git checkout -b dev origin/staging
git push origin dev
```
When you get back to the server you may need to pull.

```bash
git pull
git checkout dev
```

And you should be asking yourself what branch has the developer been working on???

<br>

[Next Step](./environment.md) - Environment
