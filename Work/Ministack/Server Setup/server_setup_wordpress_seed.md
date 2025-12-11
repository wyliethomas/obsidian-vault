# PXP Ministack Server Setup - WordPress Seed

You are attempting to set up a new WordPress seed for our developers on the MiniStack. The developer docs for creating a new project should use the zip file that you will generate at the end of this document.

If the current seed is damaged or no longer working, these are the steps used to create a new seed. 

## Setup

```bash
ssh ministack
```

```bash
ssh yosemite
```

To initialize a new WordPress project on the server you will need to create the following folders and files:

```bash
cd ~/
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

### Step 1: Make sure you have your keys

We keep our keys in Passquatch in the MiniStack group. Look for the key for the server you are on. For example, you will want the ```yosemite``` key. 

*IMPORTANT: The keys expire after 90 days so make sure the key is not expired.*

If you have a valid key, you can continue to [Step 2](#step-2-env).

If the key is expired, you will need to follow the next steps to create a new key.

Login to Tailscale and go to settings and then [keys](https://login.tailscale.com/admin/settings/keys). 

Click on Generate auth key

<img src="../assets/gen_auth_keys.png" alt="image" width="550"/>

Make the key name ```yosemite```

Make sure reusable is enabled. Set the expiration date for 90 days. Leave Ephemeral and Tags disabled.

<img src="../assets/image.png" alt="image" width="300"/>

Click Generate key

Update the Passquatch entry with the new key and expiration date

<br>


### Step 2: .env

**_This is the only file you'll need to update in order for this to run correctly._**

If you are a User on the Tailscale account. You can create a new authkey by going to the Settings tab, then under personal settings click on keys. In there you can click ```Generare auth key```. 

We need to better understand these setting and how to use the keys. For now, I have been creating reusable keys and setting the limit to 10 days.

*NOTE: Make sure this file is in your .gitignore file*

```
COMPOSE_PROJECT_NAME=[your project name]
                               
TS_AUTHKEY="[tskey you got from admin]"
TS_HOSTNAME="[project name]-[developer initial]-[year]"
TS_PRIVACY=public

```

_Note: `TS_HOSTNAME` needs to be unique. Duplicate host names in tailscale will add a `-1` to the end of your subdomain._

<br>



### Step 3: docker-compose.yml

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

### Step 4: nginx.conf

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

### Step 5: config/tailscale/tailscale-public.json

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

### Step 6: .gitignore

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


## Zip the seed file

```tar -czvf wordpress_seed.tar.gz wordpress_seed```

