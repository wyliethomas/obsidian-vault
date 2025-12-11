# PXP Ministack Local Setup - Rails Add Gems

[Previous: Initial Build](./initial_build.md)

There are some standard gems that we use that you will want to add to your Gemfile.

**Replace SQLite in the Gemfile**

```bash
gem "pg", "~> 1.1"
```

**Enable bcrypt in the Gemfile**

```bash
gem "bcrypt", "~> 3.1.7"
```

Gems we use on almost every project

```bash
gem 'faker'
gem 'figaro'
gem 'googleauth'
gem 'rack-cors'
```

**Remember that each time you change the Gemfile, you will need to build the container again.**

```bash
docker compose build
```

## First commit

Go ahead and get your initial commit to the github repo out of the way now.

```bash
git init
git add .
git commit -m "initial commit"
```

```bash
git remote add origin [repo address]
```

```bash
git push origin [branch]
```
<br>

## Build working branches

Since you're in the ```main``` branch we want to get you set on your local to work in your feature branch.

```bash
git checkout -b staging origin/main
git push origin staging
git checkout -b dev origin/staging
git push origin dev
```

Now you are in the ```dev``` branch. Lets get you in a feature branch that is branched from staging (see our github guide).

```bash
git checkout -b feature/[feature name] origin/staging
```

Now you're all set to notify the admin and get to work.

<br><br>

## Notify the admin

Before you can deploy your site to the dev server, the admin will need to initialize your server space. This would be a good point to contact the admin and let them know that your initial commit is in the repo.

You can send a simple Slack message like this:

```
Hi, I have my new Rails project up and running on my local. The initial commit is now in the repo along with the staging and dev branches. Thank you!
```

When the admin gets your notification, they will start the process of setting up the deploy pipleline while you work on your features and modules. So when you are ready to merge to dev, the server should be set up and ready to go.
<br><br>

[Next Step](./ready_to_work.md) - Ready to work

