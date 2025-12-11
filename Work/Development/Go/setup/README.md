# Setting up new Go environment in Ubuntu (manual)

## 1. Pick a version and arch
```bash
GO_VERSION=1.24.1          # <-- change to the latest from https://go.dev/dl/
ARCH=$(dpkg --print-architecture)   # prints amd64 or arm64
```

## 2. Download & install
```bash
wget https://go.dev/dl/go${GO_VERSION}.linux-${ARCH}.tar.gz
sudo rm -rf /usr/local/go
sudo tar -C /usr/local -xzf go${GO_VERSION}.linux-${ARCH}.tar.gz
```

## 3. Add Go to your PATH (for your user)
```bash
echo 'export GOROOT=/usr/local/go' >> ~/.bashrc
echo 'export GOPATH=$HOME/go' >> ~/.bashrc
echo 'export PATH=$PATH:$GOROOT/bin:$GOPATH/bin' >> ~/.bashrc
source ~/.bashrc
```

## 4. Verify
```bash
go version
go env GOPATH
```


