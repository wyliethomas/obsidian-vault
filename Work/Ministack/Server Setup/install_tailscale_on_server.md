# Installing Tailscale on Ubuntu

You are needing to add a new Ubuntu machine to the Tailscale network.

## Step 1: Add the repo

```bash
curl -fsSL https://pkgs.tailscale.com/stable/ubuntu/noble.noarmor.gpg | sudo tee /usr/share/keyrings/tailscale-archive-keyring.gpg >/dev/null
curl -fsSL https://pkgs.tailscale.com/stable/ubuntu/noble.tailscale-keyring.list | sudo tee /etc/apt/sources.list.d/tailscale.list
```


## Step 2: Install Tailscale

```bash
sudo apt-get update
sudo apt-get install tailscale
```


## Step 3: Run the service

```bash
sudo tailscale up
```

## Step 4: Confirm

You should be able to get an IP from tailscale

```bash
tailscale ip -4
```
