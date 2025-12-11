# PXP Ministack Server Setup - Rails - Environment

[Previous Step](./clone_the_project.md) - Clone the project

You will need to create a new .env file for the dev environment.

### Create a .env file

From the server.

```bash
cd ~/[project name]
```


### .env

> :exclamation: Important: You will need to make sure you are using 3 open ports not already in use in the settings below. To find out what ports are currently in use you can use this incantation.

```bash
sudo lsof -i -P -n
```

 *It's a good idea to choose your port number based on the type of service.
 For example: A DB_PORT will be ```543x``` and a NGINX_PORT will be ```80xx``` and a WEB_PORT will be ```300x```*

```bash
vim .env
```

```bash
COMPOSE_PROJECT_NAME="[project name]"

TS_AUTHKEY="[ts auth key]"
TS_HOSTNAME="[name that appears on machine list]"
TS_PRIVACY=public

DB_PORT=[use open port for 543x]
WEB_PORT=[use open rails port 300x]
NGINX_PORT=[use open port Nginx for 80xx]
```

> :star: Hint: The TS_HOSTNAME will be the name that shows up in the machine list. For example if your TS_HOSTNAME is ```pxp``` then your URL for the project would be pxp.tailf05e51.ts.net. Make sure you use valid characters when choosing this variable.

<br><br>

[Next Step](./production_mode.md) - Production Mode
