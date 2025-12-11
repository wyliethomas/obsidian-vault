# Mask ministack domains
We use the `miniproxy` server to proxy custom domains from Cloudflare to Tailscale.

```bash
ssh miniproxy
```

<br>

## Step 1: Create a new conf file
```bash
cd /etc/nginx/sites-available/
sudo vim [project-name]
```

<br>

Add this server block to the file. Replace `[domain.com]` with the domain you want to mask the Tailscale url with.

Replace `[machine]` with the name of the Tailscale machine you are pointing the domain to.
```nginx
server {
    server_name [domain.com];

    location / {
        proxy_pass https://[machine].tailf05e51.ts.net;
        proxy_ssl_server_name on;
        proxy_ssl_name [machine].tailf05e51.ts.net;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }

    proxy_connect_timeout       60s;
    proxy_send_timeout          60s;
    proxy_read_timeout          60s;
    send_timeout                60s;
}
```

<br>

If you want to proxy a url with a path, update the `proxy_pass` line to:

```conf
proxy_pass https://[machine].tailf05e51.ts.net/path-name/;
```
_Note: The trailing slash is important here._

<br>

## Step 2: Enable the conf and restart
Replace `[project-name]` with the name of your conf file.
```bash
cd /etc/nginx/sites-enabled/
sudo ln -s ../sites-available/[project-name]
```

```bash
sudo service nginx restart
```

<br>

## Step 3: Add an `A` record to Cloudflare
Point the root of your domain to the IP address of the miniproxy server (`35.166.26.236`), set the Proxy status to `DNS only`.

<br>

## Step 4: Install an SSL cert
**❗ If you are planning on setting up wildcard subdomains, you can end the domain setup now and begin the subdomain setup [here](./mask-subdomains.md). _(You'll install an SSL cert at the end of that workflow instead)_**

<br>

1. Generate a cert:

```bash
sudo cerbot --nginx
```

2. Select the domain you want the cert for.

    + Cerbot will update your conf file with the cert info.

4. Restart the server:
```bash
sudo service nginx restart
```
