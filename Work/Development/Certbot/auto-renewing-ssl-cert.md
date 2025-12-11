
# Auto-Renewing SSL Cert - Apache
### Table of Contents
1. [Install Certbot](#install-certbot)
2. [Make authenticator and cleanup scripts](#make-authenticator-and-cleanup-scripts)
3. [Generate Certificates](#generate-certificates)
4. [Wrap up and install with apache](#wrap-up-and-install-with-apache)
5. [Test auto-renewal](#test-auto-renewal)


### Docs
[https://eff-certbot.readthedocs.io/en/stable/using.html](https://eff-certbot.readthedocs.io/en/stable/using.html)

<br>

## Install Certbot
Make sure snap is up to date
```bash
sudo snap install core; sudo snap refresh core;
```
<br>Install Certbot
```bash
sudo snap install --classic certbot
```

<br>Prepare the Certbot command
```bash
sudo ln -s /snap/bin/certbot /usr/bin/certbot
```

## Make authenticator and cleanup scripts
```bash
cd /etc/letsencrypt/renewal-hooks/
```
_Note: If this directory doesn't exist, run `sudo certbot certonly` and then cancel the prompt. It will generate those directories for you._

```bash
sudo vim [PROJECT_NAME]_authenticator.sh
```
<br>Paste the following in the file:
```bash
#!/bin/bash
echo $CERTBOT_VALIDATION > /var/www/[PROJECT_NAME]/.well-known/acme-challenge/$CERTBOT_TOKEN
```
```bash
sudo vim [PROJECT_NAME]_cleanup.sh
```
<br>Paste the following in the file:
```bash
#!/bin/bash
rm -f /var/www/[PROJECT_NAME]/.well-known/acme-challenge/$CERTBOT_TOKEN
```

<br>Update file permissions
```bash
sudo chmod +x [PROJECT_NAME]_*.sh
```

<br>Make the folders `.well-known/acme-challenge` in the project directory to store the token in.
```bash
cd /var/www/[PROJECT_NAME]
mkdir -p .well-known/acme-challenge
```

## Generate Certificates
Use this command to generate certificates and to make sure the scripts are running correctly:
```bash
sudo certbot certonly --manual --preferred-challenges=http --manual-auth-hook /etc/letsencrypt/renewal-hooks/[PROJECT_NAME]_authenticator.sh --manual-cleanup-hook /etc/letsencrypt/renewal-hooks/[PROJECT_NAME]_cleanup.sh -d [subdomain].[domain] -d www.[subdomain].[domain]
```
This command should give you an SSL certificate file and an SSL certificate key file. Note the locations of both and add them to the next step.

## Configure apache conf file to support port 443
Add this to the end of the file (replacing the project name and ssl cert file destinations):
```apache
<IfModule mod_ssl.c>
<VirtualHost *:443>
        ServerName [subdomain].[domain]
        ServerAlias www.[subdomain].[domain]
        DocumentRoot /var/www/[PROJECT_NAME]/

        <Directory /var/www/[PROJECT_NAME]>
                Options Indexes FollowSymLinks MultiViews
                AllowOverride All
                #Order allow,deny
                #allow from all
        </Directory>

        ErrorLog ${APACHE_LOG_DIR}/error_[PROJECT_NAME]_ssl_static.log
        CustomLog ${APACHE_LOG_DIR}/access_[PROJECT_NAME]_ssl.log combined

Include /etc/letsencrypt/options-ssl-apache.conf
SSLCertificateFile /etc/letsencrypt/live/[subdomain].[domain]/fullchain.pem
SSLCertificateKeyFile /etc/letsencrypt/live/[subdomain].[domain]/privkey.pem
</VirtualHost>
</IfModule>
```

<br>Exit the conf file and then restart apache
```bash
sudo service apache2 restart
```


## Wrap up and install with Apache
Once your 443 port is set up, run this command to finish the job:
```bash
sudo certbot run -a manual -i apache -d [subdomain].[domain]
```

<br>Enter 1 to reinstall an existing certificate

Test the https:// url to ensure the cert worked.


## Test auto-renewal
Run this command to test the auto-renewal for the cert. This will test all certificates on the server.
```bash
sudo certbot renew --dry-run
```