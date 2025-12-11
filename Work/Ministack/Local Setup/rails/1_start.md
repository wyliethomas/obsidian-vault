# PXP Ministack Local Setup - New Rails Project

[Previous: Introduction](./readme.md)

To start a new Rails project on your localhost you will need to create the following folders and files:

```bash
mkdir [PROJECT_NAME]
```

```bash
cd [PROJECT_NAME]
```

**Create all of the necessary files.**

```bash
touch .env
touch .gitignore
mkdir -p config/tailscale
touch config/tailscale/tailscale-public.json
touch docker-compose.yml
touch docker-compose.override.yml
touch docker-compose.dev.yml
touch Dockerfile.local
touch Dockerfile.dev
touch entrypoint.sh
touch Gemfile
touch Gemfile.lock
touch nginx.conf
touch setup.sh
```

Go through each file and add the following content.

### config/tailscale/tailscale-public.json
```JSON
{
  "TCP": {                     
    "443": {
      "HTTPS": true
    }
  },
  "Web": {                     
    "${TS_CERT_DOMAIN}:443": { 
      "Handlers": {            
        "/": {                 
          "Proxy": "nginx:80"
        }
      }
    }
  },
  "AllowFunnel": {
    "${TS_CERT_DOMAIN}:443": true   
  }
}

```

### Gemfile
```gemfile
source "https://rubygems.org"  
                               
ruby "3.2.2"

# Bundle edge Rails instead: gem "rails", github: "rails/rails", branch: "main"
gem "rails", "~> 7.1.5"  
```

### Dockerfile.local
```Dockerfile
# syntax=docker/dockerfile:1   
FROM ruby:3.2.2                
RUN apt-get update -qq && apt-get install -y nodejs postgresql-client
WORKDIR /${COMPOSE_PROJECT_NAME}
COPY Gemfile /${COMPOSE_PROJECT_NAME}/Gemfile
COPY Gemfile.lock /${COMPOSE_PROJECT_NAME}/Gemfile.lock
RUN bundle install             

# Add a script to be executed every time the container starts.
COPY entrypoint.sh /usr/bin/   
RUN chmod +x /usr/bin/entrypoint.sh 
ENTRYPOINT ["entrypoint.sh"]   
EXPOSE 3000

# Configure the main process to run when running the image
CMD ["rails", "server", "-b", "0.0.0.0"]
```

### Dockerfile.dev
```Dockerfile
# syntax=docker/dockerfile:1   
FROM ruby:3.2.2
RUN apt-get update -qq && apt-get install -y nodejs postgresql-client
WORKDIR /${COMPOSE_PROJECT_NAME}
COPY Gemfile /${COMPOSE_PROJECT_NAME}/Gemfile
COPY Gemfile.lock /${COMPOSE_PROJECT_NAME}/Gemfile.lock
RUN bundle install

# Add a script to be executed every time the container starts.
COPY entrypoint.sh /usr/bin/
RUN chmod +x /usr/bin/entrypoint.sh
ENTRYPOINT ["entrypoint.sh"]
EXPOSE 3000

# Configure the main process to run when running the image
CMD ["rails", "server", "-b", "0.0.0.0"]
```

### entrypoint.sh
```bash
#!/bin/bash
set -e

# Remove a potentially pre-existing server.pid for Rails.
rm -f /${COMPOSE_PROJECT_NAME}/tmp/pids/server.pid

# Then exec the container's main process (what's set as CMD in the Dockerfile).
exec "$@"
```

### docker-compose.yml

```yml
services:
  db:
    image: postgres:latest
    container_name: ${COMPOSE_PROJECT_NAME}_db
    environment:
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: password
      POSTGRES_DB: app_db
    volumes:
      - db_data:/var/lib/postgresql/data
    ports:
      - "${DB_PORT:-5432}:5432"

  web:
    build: .
    container_name: ${COMPOSE_PROJECT_NAME}_web
    command: bash -c "rm -f tmp/pids/server.pid && bundle exec rails s -p 3000 -b '0.0.0.0'"
    volumes:
      - .:/app
    ports:
      - "${WEB_PORT:-3000}:3000"
    working_dir: /app
    environment:
      DATABASE_URL: "postgres://postgres:password@db:5432/app_db"
      RAILS_ENV: development
    depends_on:
      - db

volumes:
  db_data:
```

### docker-compose.override.yml

Used for your local environment.

```yml
version: "3.8"
services:
  web:
    build:
      context: .
      dockerfile: Dockerfile.local
    volumes:
      - .:/app
    environment:
      RAILS_ENV: development
      DATABASE_URL: "postgres://postgres:password@db:5432/app_db"

  db:
    ports:
      - "5432:5432"
```


### docker-compose.dev.yml

Used on the dev server.

```yml
services:
  web:                         
    build:                     
      context: .               
      dockerfile: Dockerfile.dev      
    environment:               
      RAILS_ENV: production    
      DATABASE_URL: "postgres://postgres:password@db:5432/app_db"
    command: bash -c "rm -f tmp/pids/server.pid && bundle exec rails s -e production -p 3000 -b '0.0.0.0'"
    ports:                     
      - "${WEB_PORT}:3000"            

  db:
    volumes:                   
      - db_data:/var/lib/postgresql/data
    ports:                     
      - "${DB_PORT:- 5432}:5432"      
  
  tailscale:                   
    image: tailscale/tailscale:latest
    container_name: ${COMPOSE_PROJECT_NAME}_tailscale
    volumes:
      - tailscale_data:/var/lib/tailscale
      - /dev/net/tun:/dev/net/tun     
      - ${PWD}/config:/config  
    cap_add:
      - NET_ADMIN              
      - SYS_MODULE             
    environment:               
      - TS_AUTHKEY=${TS_AUTHKEY}      
      - TS_HOSTNAME=${TS_HOSTNAME}    
      - TS_USERSPACE=${TS_USERSPACE:-false}
      - TS_SERVE_CONFIG=/config/tailscale/tailscale-public.json
  
  nginx:
    image: nginx:latest
    container_name: ${COMPOSE_PROJECT_NAME}_nginx
    ports:
      - "${NGINX_PORT}:80"
    volumes:
      - ./nginx.conf:/etc/nginx/nginx.conf:ro
    depends_on:
      - tailscale

volumes:
  db_data:
  web_data:
  tailscale_data:
```


### nginx.conf

Used on the dev server.

```conf
events {}

http {
    server {
        listen 80;
        server_name localhost;

        location / {
            proxy_pass http://web:3000;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
            proxy_set_header X-Forwarded-Proto $scheme;
        }
    }
}
```

### setup.sh

This only used on your local. It's intended to be a simple convenience script to re-build the environemnt durring the development process. You can modify it to fit your specific project needs.

```bash
#!/bin/bash                    

echo "-----------------------------------------------------"
echo " Building Container "   
echo "-----------------------------------------------------"
docker compose build


echo "-----------------------------------------------------"
echo " Set up APP database "   
echo "-----------------------------------------------------"
docker compose run web rake db:drop
docker compose run web rake db:create
docker compose run web rake db:migrate
docker compose run web rake db:seed


echo " "
echo " "
echo "+++++++++++++++++++++++++++++++++++++++++++++++++++++"
echo " Setup completed "
echo "+++++++++++++++++++++++++++++++++++++++++++++++++++++"
```


### .env

This should be the only file you need to edit. 

```bash
COMPOSE_PROJECT_NAME="[project name]"
```

<br><br>

[Next Step](./2_initial_build.md) - Initalize the project
