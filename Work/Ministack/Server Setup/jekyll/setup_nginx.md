# PXP Ministack Server Setup - Jekyll Setup Nginx

[Previous Step](./tunnel.md) - Tunnel

Once you have the build pipeline working, you can set up the Nginx server to serve the ```site``` directory that should now be generated in your project on every update to the ```dev``` branch

NOTE: If this is the first Jekyll site on the server you need to confirm that Nginx is intsalled and configured to allow the ```ubuntu``` user to have permission to serve the files.

```bash
sudo vim /etc/nginx/nginx.conf
```

Change the user from ```www-data``` to ```ubuntu```, save the file and restart the server.

```bash
sudo service nginx reload
```

Next make your vhost file for your project.

```bash
cd /etc/nginx/sites-available
```

Assuming you are on ```glacier```

```bash
sudo vim glacier_jekyll
```

### glacier_jekyll

If there is an existing file here, you can skip this next block and just add the location.

Be sure to update the ```[project name]``` and ```[funnel_path]``` in the path.

```conf
server {
        listen 80 default_server;
        listen [::]:80 default_server;

        server_name glacier.tailf05e51.ts.net;

        location /[funnel_path] {
            root /home/ubuntu/[project name]/_site;
            try_files $uri $uri/ /index.html
        }
}
```

If you already have a conf file here, you can just update the conf by adding another location. Add the new location block below the others.

```bash
location /[funnel_path] {
    root /home/ubuntu/[project name]/_site;
    try_files $uri $uri/ /index.html
}
```

If you had to make a new conf file, you will need to enable the new file. Otherwise skip to reload nginx.

```bash
cd /etc/nginx/sites-enabled
```

```bash
sudo ln -s ../sites-available/[your conf]
```

Reload Nginx

```bash
sudo service nginx reload
```

<br><br>

[Next Step](open_the_site.md) - Open the site
