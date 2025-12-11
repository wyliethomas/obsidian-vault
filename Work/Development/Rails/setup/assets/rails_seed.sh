#!/bin/bash

#
# Handle arguments
#
usage="     Usage:\n     rails-seed [project_name]\n"
if [ "$#" -lt 1 ]; then
    echo -e "\n Please provide a project name.\n"
    echo -e "$usage"

    exit 1
elif [ "$#" -gt 1 ]; then
    echo -e "\n Too many arguments.\n"
    echo -e "$usage"

    exit 1
fi

if [[ "$1" == *"-"* || "$1" == *" "* ]]; then
    echo -e "\n Project names can't contain hyphens or spaces.\n"
    echo -e "$usage"

    exit 1
fi

# 
# Set up folder
#
if test -d $1; then
    echo -e "\n A directory already exists with that project name.\n"
    echo -e " Pick a new project name so your other directory doesn't get overwritten.\n"
    echo -e "$usage"
    exit 1
fi

mkdir $1
cd $1

#
# Build files
#
echo "-----------------------------------------------------"
echo " Setting up .env"
echo -e "-----------------------------------------------------\n"
env="COMPOSE_PROJECT_NAME=\"$1\""

echo -e "$env" > .env

echo "-----------------------------------------------------"
echo " Setting up docker-compose.yml"
echo -e "-----------------------------------------------------\n"
docker_compose="services:
  db:
    image: postgres:latest
    container_name: \${COMPOSE_PROJECT_NAME}_db
    environment:
      POSTGRES_USER: docker
      POSTGRES_PASSWORD: docker
    ports:
      - 5432:5432
  web:
    build: .
    container_name: \${COMPOSE_PROJECT_NAME}_web
    command: bash -c \"rm -f tmp/pids/server.pid && bundle exec rails s -p 3000 -b '0.0.0.0'\"
    volumes:
      - .:/app
    ports:
      - \"3000:3000\"
    working_dir: /app
    depends_on:
      - db"

echo -e "$docker_compose" > docker-compose.yml


echo "-----------------------------------------------------"
echo " Setting up Dockerfile"
echo -e "-----------------------------------------------------\n"

dockerfile="# syntax=docker/dockerfile:1   
FROM ruby:3.2.2
RUN apt-get update -qq && apt-get install -y nodejs postgresql-client
WORKDIR /\${COMPOSE_PROJECT_NAME}
COPY Gemfile /\${COMPOSE_PROJECT_NAME}/Gemfile
COPY Gemfile.lock /\${COMPOSE_PROJECT_NAME}/Gemfile.lock
RUN bundle install

# Add a script to be executed every time the container starts.
COPY entrypoint.sh /usr/bin/
RUN chmod +x /usr/bin/entrypoint.sh
ENTRYPOINT [\"entrypoint.sh\"]
EXPOSE 3000

# Configure the main process to run when running the image
CMD [\"rails\", \"server\", \"-b\", \"0.0.0.0\"]
"

echo -e "$dockerfile" > Dockerfile


echo "-----------------------------------------------------"
echo " Setting up entrypoint.sh"
echo -e "-----------------------------------------------------\n"

entrypoint="#!/bin/bash
set -e

# Remove a potentially pre-existing server.pid for Rails.
rm -f /\${COMPOSE_PROJECT_NAME}/tmp/pids/server.pid

# Then exec the container's main process (what's set as CMD in the Dockerfile).
exec \"\$@\"
"

echo -e "$entrypoint" > entrypoint.sh


echo "-----------------------------------------------------"
echo " Setting up Gemfile"
echo -e "-----------------------------------------------------\n"

gemfile="source \"https://rubygems.org\"

ruby \"3.2.2\"

# Bundle edge Rails instead: gem \"rails\", github: \"rails/rails\", branch: \"main\"
gem \"rails\", \"~> 7.1.4\"
"

echo -e "$gemfile" > Gemfile


echo "-----------------------------------------------------"
echo " Setting up Gemfile.lock"
echo -e "-----------------------------------------------------\n"

touch Gemfile.lock


echo "-----------------------------------------------------"
echo " Setting up setup script"
echo -e "-----------------------------------------------------\n"

setup="#!/bin/bash                    

echo \"-----------------------------------------------------\"
echo \" Removing Orphan Containers \"   
echo \"-----------------------------------------------------\"
docker compose down --remove-orphans


echo \"-----------------------------------------------------\"
echo \" Building Container \"   
echo \"-----------------------------------------------------\"
docker compose build


echo \"-----------------------------------------------------\"
echo \" Set up APP database \"   
echo \"-----------------------------------------------------\"
docker compose run web rake db:drop
docker compose run web rake db:create
docker compose run web rake db:migrate
docker compose run web rake db:seed


echo -e \"\n\n+++++++++++++++++++++++++++++++++++++++++++++++++++++\"
echo \" Setup completed \"
echo \"+++++++++++++++++++++++++++++++++++++++++++++++++++++\"
"

echo -e "$setup" > setup.sh

chmod +x setup.sh

#
# Build project
#
echo "-----------------------------------------------------"
echo " Installing gems / dependencies"
echo -e "-----------------------------------------------------\n"
docker compose build

echo -e "\n-----------------------------------------------------"
echo " Building container"
echo -e "-----------------------------------------------------\n"
docker compose run --no-deps web rails new . --force --database=postgresql

echo -e "\n-----------------------------------------------------"
echo " Repairing Dockerfile"
echo -e "-----------------------------------------------------\n"
echo -e "$dockerfile" > Dockerfile

echo "-----------------------------------------------------"
echo " Adding our favorite gems"
echo -e "-----------------------------------------------------\n"
gems="gem 'faker'
gem 'figaro'
gem 'googleauth'
gem 'rack-cors'"

echo -e "$gems" >> Gemfile

echo "-----------------------------------------------------"
echo " Rebuilding"
echo -e "-----------------------------------------------------\n"
docker compose build


#
# Prepare database
#
echo -e "\n-----------------------------------------------------"
echo " Setting up database.yml"
echo -e "-----------------------------------------------------\n"
database="default: &default
  adapter: postgresql
  encoding: unicode
  host: db
  username: <%= Figaro.env.postgres_user %>
  password: <%= Figaro.env.postgres_pass %>
  pool: 5
  timeout: 5000

development:
  <<: *default
  database: $1_development

# Warning: The database defined as \"test\" will be erased and
# re-generated from your development database when you run \"rake\".
# Do not set this db to the same as development or production.
test:
  <<: *default
  database: $1_test

production:
  <<: *default
  database: $1_production
"

echo -e "$database" > config/database.yml


echo "-----------------------------------------------------"
echo " Setting up application.yml"
echo -e "-----------------------------------------------------\n"
application="production:
  postgres_user: docker
  postgres_pass: docker
development:
  postgres_user: docker
  postgres_pass: docker
test:
  postgres_user: docker
  postgres_pass: docker
"

echo -e "$application" > config/application.yml


echo "-----------------------------------------------------"
echo " Updating .gitignore"
echo -e "-----------------------------------------------------\n"

ignore="
# Ignore secret files
*/application.yml
*/database.yml
*/storage.yml

# Ignore generated vim files
.DS_Store
*.swp"

echo -e "$ignore" >> .gitignore

echo "+++++++++++++++++++++++++++++++++++++++++++++++++++++"
echo " SETUP COMPLETE"
echo -e "+++++++++++++++++++++++++++++++++++++++++++++++++++++\n"
echo -e "    You're all set! The project is built and ready for db setup.\n"
echo -e "    Run the setup script to create, migrate, and seed your database.\n"
echo -e "\tcd $1/"
echo -e "\t./setup.sh\n"
