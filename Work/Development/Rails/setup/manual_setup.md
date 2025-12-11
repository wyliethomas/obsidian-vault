# Setting up new rails environment in Docker ( Manual )

**Table of Contents**
+ [Download the rails seed](#download-the-rails-seed)
+ [Name your project](#name-your-project)
+ [Generate rails project](#generate-rails-project)
+ [Generate the database](#generate-the-database)
+ [Run the server](#run-the-server)
+ [Troubleshooting](#troubleshooting)


## Download the rails seed
You can find the seed [here](./assets/rails_seed.zip)

## Name your project
The project name is declared in the .env file.
```bash
vim .env
```

Replace `[project name]` with the name of your project.
```bash
COMPOSE_PROJECT_NAME="[project name]"
```
_Note: The project name can't have hyphens, stick with underscores. It doesn't have to match the directory name._

## Generate rails project
_**Note: Grab a copy of the Dockerfile. The next step will modify it and we'll want to restore the original file contents.**_

1. Build the project to install gems and dependencies
```bash
docker compose build
```
2. Run this command to build the container from the dockerfile
```bash
docker compose run --no-deps web rails new . --force --database=postgresql
```
<br>

3. Fix the Dockerfile. Replace all of the generated junk with the stuff you started with.

4. Rebuild the project after updating the Dockerfile
```bash
docker compose build
```

## Generate the database
1. Open the `database.yml` file
```bash
vim config/database.yml
```

2. Delete all contents
3. Paste in the following and replace `[project name]` with the same name you set in your `.env` file.
```yml
default: &default
  adapter: postgresql
  encoding: unicode
  host: db
  username: docker
  password: docker
  pool: 5
  timeout: 5000

development:
  <<: *default
  database: [project name]_development

# Warning: The database defined as "test" will be erased and
# re-generated from your development database when you run "rake".
# Do not set this db to the same as development or production.
test:
  <<: *default
  database: [project name]_test

production:
  <<: *default
  database: [project name]_production

```

_Note: It's best practice to replace the username and password with environment variables instead of hardcoding them here._

<br>

4. Create the database
```bash
docker compose run web rake db:create
```


## Run the server

```bash
docker compose up
```
You should see the default rails page in your browser at `http://localhost:3000`

<br>

# Troubleshooting
## Could not find [...] in locally installed gems
This means that you may have missed the build step at the end of the [Generate rails project](#generate-rails-project) step.

Run this to build the project and install gems:
```bash
docker compose build
```

<br>

## ActiveRecord::NoDatabaseError
This means you may have forgotten to create the database or update your database.yml file.

Revisit the [Generate the database](#generate-the-database) step and see if that helps.
