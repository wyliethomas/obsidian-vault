# Deploy WordPress on Ubuntu (24.04)

## 1. Move the site and db dump to the server
Pretty straightforward.

If you need, you can add the `ubuntu` user to the `www-data` group using this command:
```bash
sudo adduser ubuntu www-data
```

<br>
You can check the users in the `www-data` group by using this command:

```bash
grep ^www-data /etc/group
```

<br>

## 2. Set up Apache connection
### Create conf file
Replace `[project name]` with the name of your site (preferably matching the `/var/www/` directory name.)
```bash
cd /etc/apache2/sites-available
sudo vim [project name].conf
```

Paste this in your conf file, replacing the two placeholders listed below.
+ Replace `[project domain]` with the domain of your site (ex: yourdomain.com). 
+ Replace `[project name]` with the name of your site's directory in `/var/www/`
```apache
<VirtualHost *:80>
        ServerName [project domain]
        DocumentRoot /var/www/[project name]

        <Directory /var/www/[project name]>
                Options Indexes FollowSymLinks MultiViews
                AllowOverride All
                Order allow,deny
                allow from all
        </Directory>

        ErrorLog ${APACHE_LOG_DIR}/error_[project name].log
        CustomLog ${APACHE_LOG_DIR}/access_[project name].log combined

        RewriteEngine on
        RewriteCond %{SERVER_NAME} =[project domain]
        #RewriteRule ^ https://%{SERVER_NAME}%{REQUEST_URI} [END,NE,R=permanent]
</VirtualHost>

#<IfModule mod_ssl.c>
#<VirtualHost *:443>
#       ServerName [project domain]
#        ServerAlias www.[project domain]
#        DocumentRoot /var/www/[project name]/
#
#        <Directory /var/www/[project name]/>
#                Options Indexes FollowSymLinks MultiViews
#                AllowOverride All
#                #Order allow,deny
#                #allow from all
#        </Directory>
#
#        ErrorLog ${APACHE_LOG_DIR}/error_[project name]_ssl_static.log
#        CustomLog ${APACHE_LOG_DIR}/access_[project name]_ssl.log combined
#
#        Include /etc/letsencrypt/options-ssl-apache.conf
#        SSLCertificateFile /etc/letsencrypt/live/[project domain]/fullchain.pem
#        SSLCertificateKeyFile /etc/letsencrypt/live/[project domain]/privkey.pem
#</VirtualHost>
#</IfModule>
```

_Note: You'll uncomment everything else once your SSL cert is installed._


> <br>💡 _**For our VIM nerds:**_ <br>
> Here's a fun search and replace command (start in `--NORMAL--` mode):<br><br>
>`:%s/\[project domain\]/yourdomain.com/g`<br><br>

<br>

### Enable rewrite module
If you haven't already, enable apache's rewrite module to prepare for the https redirect in your conf.
```bash
sudo a2enmod rewrite
```
<br>

### Enable the site
```bash
sudo a2ensite [project name].conf
```
<br>

### Restart the server
```bash
sudo service apache2 restart
```
<br><br>

## 3. Set up Database
### Get into MySQL command line
```bash
mysql -u root -p
```
<br>

### Create a new database
Replace `[db_name]`, `[db_user]`, `[db_password]`, and `[db_host]` with the values declared in your `wp-config.php` file.
```mysql
CREATE DATABASE [db_name];
```
```mysql
CREATE USER ‘[db_user]’@'[db_host]' identified by '[db_password]';
```
```mysql
GRANT ALL PRIVILEGES ON *.* TO ‘[db_user]’@’[db_host]’ WITH GRANT OPTION;
```
```mysql
FLUSH PRIVILEGES;
```
```mysql
exit
```
<br>

> <br>:exclamation: _NOTE: Be sure to include single quotes around user, host, and password._<br><br>

<br>

### Upload existing database
```bash
mysql -u root -p [db_name] < dbdump.sql
```

<br>

## 4. Update DNS records and install cert
Now you're ready to point the DNS to the new site.

Follow [this guide](../certbot/auto-renewing-ssl-cert.md) to install a cert.

<br><br><br>

# Troubleshooting
## `ERR_CONNECTION_REFUSED`
### 1. Confirm DNS
If your not seeing a dns probe error, this probably isn't the issue. Doesn't hurt to check though. Ping the domain to see if it shows the correct IP address:
```bash
ping yourdomain.com
```

If you're not seeing the correct IP address, double check your DNS records or wait for them to fully propagate. You can also use [whatsmydns.net](https://www.whatsmydns.net/) if you think your machine may be caching DNS records.

If you see the correct IP address in the output, move onto the next step.

<br>

### 2. Check Apache error/access logs
Located at `/var/log/apache2/`, you should see both `error.log` and possibly your `error_[project name].log` file declared in your conf.

Watch live updates on the log:
```bash
tail -f [file name].log
```

Hard refresh your browser. If you're not seeing the file update, it's not hitting your log.

Run the same command to check different log files and see if there are errors that you can action on. 

If you're not seeing anything hitting your logs, move onto the next step.

<br>

### 3. Confirm AWS EC2 instance is exposing the correct ports
Look at the Security tab when viewing the instance. Scroll down to the `Inbound rules` section and make sure you see entries for `80` and `443`, both with the source `0.0.0.0/0`.

If either of those are missing, add them.

If they're both present, move to the next step.

<br>

### 4. See what ports Apache is listening on:
```bash
sudo ss -tulpn | grep apache
```

You should see entries for :80 and :443.

Additionally, you can check connectivity from your local machine. On your local, run these two commands:
```bash
nc -vz yourdomain.com 80
nc -vz yourdomain.com 443
```

You should see success messages for both.

If you see "connection refused" on the 443 command, make sure you enable the SSL listener for apache:
```bash
sudo a2enmod ssl
sudo systemctl reload apache2
```

Then try the above 3 commands again to see if that fixed it.