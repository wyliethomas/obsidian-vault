# Configure server

Previous Step - [Install Ruby](./1_install_ruby.md)

| Table of Contents |
|-------------------|
| [Installation](#installation) |
| [Configuration](#configuration) |

## Installation
### Nginx
```bash
sudo apt-get install nginx
```

### Passenger
```bash
# Install our PGP key and add HTTPS support for APT
sudo apt-get install -y dirmngr gnupg apt-transport-https ca-certificates curl

curl https://oss-binaries.phusionpassenger.com/auto-software-signing-gpg-key.txt | gpg --dearmor | sudo tee /etc/apt/trusted.gpg.d/phusion.gpg >/dev/null

# Add our APT repository
sudo sh -c 'echo deb https://oss-binaries.phusionpassenger.com/apt/passenger noble main > /etc/apt/sources.list.d/passenger.list'
sudo apt-get update

# Install Passenger + Nginx module
sudo apt-get install -y libnginx-mod-http-passenger
```

<br>

## Configuration
### Enable the passenger nginx module
```bash
if [ ! -f /etc/nginx/modules-enabled/50-mod-http-passenger.conf ]; then sudo ln -s /usr/share/nginx/modules-available/mod-http-passenger.load /etc/nginx/modules-enabled/50-mod-http-passenger.conf ; fi

sudo ls /etc/nginx/conf.d/mod-http-passenger.conf
```

[Source](https://www.phusionpassenger.com/docs/advanced_guides/install_and_upgrade/nginx/install/oss/noble.html)

### Point passenger to the correct Ruby version
```bash
sudo vim /etc/nginx/conf.d/mod-http-passenger.conf
```

<br>Change the `passenger_ruby` line to match the following:
```bash
passenger_ruby /home/ubuntu/.rbenv/shims/ruby;
```

### Check installation
```bash
sudo /usr/bin/passenger-config validate-install
```
```bash
sudo /usr/sbin/passenger-memory-stats
```

```bash
sudo service nginx start
```
Check and make sure NGINX is running by visiting your server's public IP address in your browser and you should be greeted with the "Welcome to NGINX" message.

### Configure NGINX
Disable default NGINX conf and add one for your project instead.
```bash
sudo rm /etc/nginx/sites-enabled/default
sudo vim /etc/nginx/sites-available/[PROJECT_NAME]
```

<br>Paste the following in the NGINX conf file:
```nginx
server {
  listen 80;
  listen [::]:80;

  server_name [DOMAIN_NAME];
  root /home/ubuntu/[PROJECT_NAME]/public;

  passenger_enabled on;
  passenger_app_env production;
  passenger_preload_bundler on;

  location /cable {
    passenger_app_group_name [PROJECT_NAME]_websocket;
    passenger_force_max_concurrent_requests_per_process 0;
  }

  # Allow uploads up to 100MB in size
  client_max_body_size 100m;

  location ~ ^/(assets|packs) {
    expires max;
    gzip_static on;
  }
}
```

<br>Enable your new conf
```bash
cd /etc/nginx/sites-enabled
sudo ln -s /etc/nginx/sites-available/[PROJECT_NAME] .
```


<br>Save the file and reload NGINX to load the new server files
```bash
sudo service nginx reload
```

<br><br>

Next Step - [Create Database](./3_create_database/README.md)
