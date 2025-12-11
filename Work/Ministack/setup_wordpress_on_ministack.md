# PXP MiniStack - New WordPress site on a MiniStack server

You are attempting to install a new WordPress site on a MiniStack LAMP server on a private server on a private VPN. To do this, you are going to need to take a few extra steps that you would on a public server.


## 1. Get on the server

SSH into the aws-ministack

```bash
ssh aws-ministack
```

Then ssh into the LAMP server. 

```bash
ssh yosemite
```



## 2. Install a new instance of WordPress

```bash
cd /var/www
```

```bash
mkdir [project name]
```

```bash
cd [project name]
```

```bash
wp core download
```

## 3. Create a .htaccess

```bash
<IfModule mod_rewrite.c>
RewriteEngine On
RewriteBase /[project name]/
RewriteRule ^index\.php$ - [L]
RewriteCond %{REQUEST_FILENAME} !-f
RewriteCond %{REQUEST_FILENAME} !-d
RewriteRule . /[project name]/index.php [L]
</IfModule>
```


## 4. Set up Virtual Host

```bash
cd /etc/apache2/sites-enabled
```

```bash
sudo vim [project name]
```

Paste this in:

```bash
<VirtualHost *:84>
        ServerName yosemite.tailf05e51.ts.net
        DocumentRoot /var/www/[project name]

        <Directory /var/www/[project name]>
                Options Indexes FollowSymLinks MultiViews
                AllowOverride All
                Order allow,deny
                allow from all
        </Directory>

        #Include sites-available/global.conf

        ErrorLog ${APACHE_LOG_DIR}/error_[project name].log
        CustomLog ${APACHE_LOG_DIR}/access_[project name].log combined

        RewriteEngine on
</VirtualHost>
```

Restart Apache

```bash
sudo service apache2 restart
```


## 5. Put the FUN in funnel

Before creating a new funnel you will need to know what ports are already in use **so you dont overwrite an existing port**. You can use this command to see the Tailscale ports already in use:

```bash
tailscale funnel status
```

Create a new funnel with the port number being 1 greater than the last one. For example. If the last port created on tailscale was port 86. You will want to use port 87 in the next command.

```bash
sudo tailscale funnel --set-path=/var/www/[project name] --bg [port]
```

You will see the path from tailscale:

```https://yosemite.tailf05e51.ts.net/[project name]```


## 6. Apache ports.conf

You need to make sure that Apache is listening on the port that you assigned. 

```bash
sudo vim /etc/apache2/ports.conf
```

Add your new port to the list.

```bash
Listen 80
Listen 81
Listen 82
Listen 83
Listen 84
[add your port here]
```




## 7. Set up Mysql

Next you will need to create a database.

```bash
mysql -u root -p
```
 
(password)

```bash
CREATE DATABASE project_database;
```


## 8. Update wp-config

From the project directory in ```/var/www``` create a new wp-config.php file.

```bash
cp wp-config-sample.php wp-config.php
```

```bash
vim wp-config.php
```

Change these:

```bash
define( 'DB_NAME', '[project name]' );

/** Database username */
define( 'DB_USER', 'root' );

/** Database password */
define( 'DB_PASSWORD', 'password' );
```


Add these in the list of definitions

```bash
define( 'WP_HOME', 'https://yosemite.tailf05e51.ts.net/[project name]' );
define( 'WP_SITEURL', 'https://yosemite.tailf05e51.ts.net/[project name]' );

```



## 9. Confirm site is available

```bash
https://yosemite.tailf05e51.ts.net/[project name]
```

If you see the install page you set it up correctly

TODO: fix login

## 10. Connect the github repo

To access the server, github will need to be given an OAuth key and you will need to create an action. You can checkout the github documentation here.


