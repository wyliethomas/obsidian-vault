# Mask ministack subdomains

## Step 1: Set up the domain
Follow the domain setup [here](./mask-domains.md).

This will set you up for the next steps.

<br>

## Step 2: Update nginx conf
Look for the line that declares the `server_name`. (_Ex: `server_name [domain.com];`_)

Update it to include all subdomains:
```nginx
server_name [domain.com] *.[domain.com];
```

<br>

## Step 3: Add CNAME to Cloudflare
Point the CNAME record to your root domain (not the tailscale domain). Make sure Proxy status is set to `DNS only`.
![cf-cname](./assets/cf-cname.png)

<br>

## Step 4: Set up wildcard cert
Follow the instructions in our dev knowledge base [here](https://github.com/PXP200/knowledge_base/blob/main/certbot/wildcard-ssl-cert--cloudflare.md)

<br>

# Resources
+ [Certbot Wildcard Instructions](https://certbot.eff.org/instructions?ws=nginx&os=snap&tab=wildcard)
+ [Cerbot Cloudflare Plugin docs](https://certbot-dns-cloudflare.readthedocs.io/en/stable/)