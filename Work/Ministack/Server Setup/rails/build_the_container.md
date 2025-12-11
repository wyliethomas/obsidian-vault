# PXP Ministack Server Setup - Rails - Build the container

[Previous Step](./production_mode.md) - Production Mode

Finally! To build the container you will need to specify what docker compose config you want to use.

Pull the updated ```dev``` branch

```bash
git pull origin dev
```

Attempt a build

```bash
export $(cat .env | xargs) && docker compose -f docker-compose.yml -f docker-compose.dev.yml build
```
_If Docker isn't installed on the server, follow [this guide](../install_docker.md)._

Migrate the database.

```bash
export $(cat .env | xargs) && docker compose -f docker-compose.yml -f docker-compose.dev.yml run web rake db:migrate
```

Run the server

```bash
export $(cat .env | xargs) && docker compose -f docker-compose.yml -f docker-compose.dev.yml up -d
```

It's nasty and you dont want to have to do this too often. The good news is that you will need that command on the rare occation after this initial set up.

## Tailing the log

You first few times through its a good idea to tail the logs. The above command could look like it completed successfuly but when you look at the logs you might find one of the containers isnt running. 

Are all the containers running that you expected:

```bash
docker compose ps
```

Tail ALL of the logs

```bash
docker compose logs -f
```

Or you can tail just specific container logs

```bash
docker compose logs web -f
```

```bash
docker compose logs nginx -f
```

## Aliases
The server you're on might have aliases for the above commands.

| Alias | Action|
|-------|-------|
| `docker_build` | Runs the build command from above |
| `docker_migrate` | Runs the migrate command from above |
| `docker_up` | Runs the compose up command from above |
| `docker_c` | Enter the rails console |
| `docker_all_logs` | `docker compose logs -f` |
| `docker_rails_log` | `docker compose logs web -f` |
| `docker_nginx_log` | `docker compose logs nginx -f` |
| `docker_db_log` | `docker compose logs nginx -f` |
| `docker_ts_log` | `docker compose logs tailscale -f` |

<br><br>

[Next Step](./test.md) - Test

# Troubleshooting

If you get an error, you can read the logs using this command:
```bash
docker compose logs -f
```

### `Error finding network`
```bash
docker compose down --volumes --remove-orphans
```
```bash
docker network prune -f
```
```bash
export $(cat .env | xargs) && docker compose -f docker-compose.yml -f docker-compose.dev.yml up -d
```

### Ever wish you could get inside a container and walk around?

Just change the service name to what you need and you're in.

```bash
docker compose exec -it [service name] bash
```

### Or if you want to get into the Rails console

```bash
docker compose exec -it web rails c
```

### No Migrations

Duh. The dev branch prolly dont have any yet until you merge the feature branches. Be cool. Pretend you knew this.
