# Install Docker on Ubuntu

## 1. Prep & remove any old bits
```bash
sudo apt-get update
sudo apt-get remove -y docker docker-engine docker.io containerd runc || true
```

## 2. Add the official Docker apt repo
```bash
sudo apt-get install -y ca-certificates curl gnupg
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg

echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
  https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo $VERSION_CODENAME) stable" \
| sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt-get update
```

## 3. Install the Docker stack
```bash
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

## 4. Enable + start services
```bash
sudo systemctl enable --now docker
sudo systemctl enable --now containerd
```

## 5. Use Docker without sudo
```bash
sudo usermod -aG docker $USER
# log out and back in (or):
newgrp docker
```

## 6. Quick sanity checks
```bash
docker version
docker info
docker run --rm hello-world
docker compose version
```

Optional but recommended for your ministack
### A. Cap container logs + set default address pools

Helps keep disks from filling and avoids subnet collisions on multi-host stacks/VPNs.

```bash
sudo mkdir -p /etc/docker
sudo tee /etc/docker/daemon.json >/dev/null <<'JSON'
{
  "log-driver": "json-file",
  "log-opts": { "max-size": "10m", "max-file": "3" },
  "default-address-pools": [
    { "base": "10.20.0.0/16", "size": 24 }
  ]
}
JSON

sudo systemctl restart docker
```

Adjust 10.20.0.0/16 if it overlaps anything in your LAN/VPN; each new bridge network will get a /24 from that pool.
