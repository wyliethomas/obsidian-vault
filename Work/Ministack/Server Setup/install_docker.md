# PXP Ministack Server Setup - Install Docker

You have discovered that the Ministack server you are working on does not have Docker. The following steps are how you set up the server with Docker so you can start building project seeds and setting up new projects on the server.

*These steps were taken from dockers documentation [here](https://docs.docker.com/engine/install/ubuntu/).*

The following steps assume that you know what server you are on and that you have already shelled into it.


## Step 1: Get the server ready

Some repo keys will need to be added.

```bash
sudo apt-get update
sudo apt-get install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
```

Add the repo to your apt resources and update.

```bash
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt-get update
```


## Step 2: Install the Docker packages

```bash
sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```


## Step 3: Verify the installation

```bash
sudo docker run hello-world
```


## Step 4: Set permissions

You wont want to use sudo everytime you run a docker command. Add your current user to the docker group.

```bash
sudo gpasswd -a $USER docker
```

You will need to close your terminal session and SSH back in.

```bash
exit
```

You should be on the Ministack server now. Now SSH back into your server.

```bash
ssh badlands
```


