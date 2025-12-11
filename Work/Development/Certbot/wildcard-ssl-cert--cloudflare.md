# Wildcard SSL Cert - Cloudflare

### Table of Contents
1. [Get API key from Cloudflare for your domain](#step-1-get-api-key-from-cloudflare-for-your-domain)
2. [Create credentials file](#step-2-create-credentials-file)
3. [Generate certificate](#step-3-generate-certificate)

<br>

## Step 1: Get API key from Cloudflare for your domain
1. On the right side of the overview of your domain, follow the `Get your API token` link.
![cf-go-to-api-tokens](./assets/cf-go-to-api-tokens.png)

2. Click `Create Token`
![cf-create-token](./assets/cf-create-token.png)

3. Edit zone DNS > Click the `Use template` button.
![cf-dns-zone](./assets/cf-dns-zone.png)

4. In the dropdown, select the domain the cert will be for.

5. After this, you should get an api key. You'll use this in the next step.

<br>

## Step 2: Create credentials file
```bash
mkdir ~/.secrets
cd ~/.secrets
```
Update `[project-name]` to match the name of your project.
```bash
touch cf-[project-name].ini
chmod 600 cf-[project-name].ini
```

### `cf-[project-name].ini`
```bash
vim cf-[project-name].ini
```

Replace `[api-key]` with the key you got from [Step 1](#step-1-get-api-key-from-cloudflare-for-your-domain)
```ini
# Cloudflare API token used by Certbot
dns_cloudflare_api_token = [api-key]
```

<br>

## Step 3: Generate certificate
Update `[project-name]` to match the name of your project (should match [`.ini`](#cf-project-nameini) file name).

Update `[domain.com]` to the domain you want a cert for.
```bash
sudo certbot certonly --dns-cloudflare --dns-cloudflare-credentials ~/.secrets/cf-[project-name].ini -d [domain.com] -d *.[domain.com]
```

_This command will generate one certificate for your domain and all subdomains of that domain._