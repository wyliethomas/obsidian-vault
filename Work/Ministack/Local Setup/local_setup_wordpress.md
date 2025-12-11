# PXP Ministack Local Setup - WordPress

### Before you get started

There are a couple things you will need. First, you need to know how to set up and work within docker containers. When you create the docker container, it will add itself to our Tailscale network. 

In order for our ministack server to serve the site to the public, it is important that the tailscale service in the docker-compose file is properly set up.


### Share your localhost

It is possible to share your localhost site temporarily if needed. There are several steps you can take to make it visible to the outside. Otherwise, your localhost remains private and not accessible to the outside.



## Setup

To initialize a new WordPress project on your localhost you will need to create the following folders and files:

```bash
mkdir [PROJECT_NAME]
cd [PROJECT_NAME]
```

```bash
touch .env
touch .gitignore
mkdir -p config/tailscale
touch config/tailscale/tailscale-public.json
touch docker-compose.yml
touch nginx.conf
```


### .env

**_This is the only file you'll need to update in order for this to run correctly._**

*NOTE: Make sure this file is in your .gitignore file*

```
COMPOSE_PROJECT_NAME=[your project name]
                               
TS_AUTHKEY="[tskey you got from admin]"
TS_HOSTNAME="[project name]-[developer initial]-[year]"
TS_PRIVACY=public

```

_Note: `TS_HOSTNAME` needs to be unique. Duplicate host names in tailscale will add a `-1` to the end of your subdomain._

<br>

### docker-compose.yml

```yml
services:
  db:
    image: mysql:8
    container_name: ${COMPOSE_PROJECT_NAME}_db
    volumes:
      - db_data:/var/lib/mysql 
    restart: always
    environment:               
      MYSQL_ROOT_PASSWORD: somewordpress
      MYSQL_DATABASE: wordpress
      MYSQL_USER: wordpress
      MYSQL_PASSWORD: wordpress

  wordpress:
    depends_on:
      - db
    image: wordpress:6.5.5-php8.1   
    container_name: ${COMPOSE_PROJECT_NAME}_wordpress
    volumes:
      - wordpress_data:/var/www/html  
      - ./wp-content:/var/www/html/wp-content
    restart: always
    environment:
      WORDPRESS_DB_HOST: db:3306      
      WORDPRESS_DB_USER: wordpress    
      WORDPRESS_DB_PASSWORD: wordpress
      WORDPRESS_DB_NAME: wordpress    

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
      #- TS_PRIVACY=${TS_PRIVACY:-private}

  nginx:
    image: nginx:1.27.0
    container_name: ${COMPOSE_PROJECT_NAME}_nginx
    volumes:
      - ./nginx.conf:/etc/nginx/nginx.conf:ro
    depends_on:
      - wordpress
      - tailscale
    restart: always
volumes:
  db_data:
  wordpress_data:
  tailscale_data:

```

<br>

### nginx.conf

```conf
events {
    worker_connections 1024;   
}

http {
    server {
        listen 8000;
  
        # The specific value upgrade-insecure-requests instructs the browser to automatically upgrade all navigational requests from HTTP to HTTPS.
        # This means that if a webpage served over HTTPS includes links or references to resources loaded over HTTP, the browser will attempt to load these resources over HTTPS instead.
        # Wordpress has a lot of resources that are loaded over HTTP, so this is a good way to ensure that all resources are loaded over HTTPS.
        add_header Content-Security-Policy "upgrade-insecure-requests";

        location / {
            proxy_pass http://wordpress:80; 
            proxy_set_header Host $host;    
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
            proxy_set_header X-Forwarded-Proto $scheme;
        }
    }
}
```

<br>

### config/tailscale/tailscale-public.json

```json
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
          "Proxy": "nginx:8000"
        }
      }
    }
  },
  "AllowFunnel": {
    "${TS_CERT_DOMAIN}:443": true   
  }
}
```

<br>

### .gitignore

```
/wp-admin/
/wp-content/index.php
/wp-content/languages
/wp-content/plugins/index.php
/wp-content/themes/index.php
/wp-includes/
/index.php
/license.txt
/readme.html
/wp-*.php
/xmlrpc.php

# Configuration
.env
wp-config.php

# Example themes
/wp-content/themes/twenty*/

# Example plugin
/wp-content/plugins/hello.php

# Uploads
/wp-content/uploads/

# Log files
*.log

# htaccess
/.htaccess
```

<br>

## Run the container

To start the container in the background:

```docker compose up -d```

To view the logs for the container:

```docker compose logs -f```

To stop the container:

``` docker compose stop```


<br>

### View in browser

```
https://[TS_HOSTNAME].tailf05e51.ts.net
```

_`TS_HOSTNAME` comes from your `.env` file._

<br><br>

