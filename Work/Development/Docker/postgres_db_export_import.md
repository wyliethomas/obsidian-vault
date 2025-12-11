# Postgres DB Export & Import
| Table of contents |
|-------------------|
| [Export](#export) |
| [Import](#import) |


## Export
You will need a few things to be able to export the database. They are explained in greater detail below.

| Variable          |
|-------------------|
| [`[container-name]`](#container-name)|
| [`[db-user]`](#db-user)   |
| [`[db-name]`](#db-name) |
| [`[file-name]`](#file-name)     |

<br>

Run this command to create a database dump.
```bash
docker exec -it [container-name] pg_dump -U [db-user] [db-name] > [file-name].sql
```

<br>

### `[container-name]`
The name of the database container you need to export from (_Ex: `project_name_db`_). The container ID will also work.

_Note: Make sure the container is running (`docker compose up`). Then run the `docker compose ps` command to list running containers._

### `[db-user]`
The user specified in your `config/database.yml` file. If the project is using environment variables, it may be in the `config/application.yml` file instead.

### `[db-name]`
The name of the database for the environment you want to export (Ex: `project_name_development`)

To list databases in a postgres container, use this command:
```bash
docker exec -it [container-name] psql -h localhost -U [db-user]
```

### `[file-name]`
The file name for the db dump. You can call it whatever you want, but make it a `.sql` file.

<br>

## Import
### 1. Prepare the database
Make sure the database is empty, but has migrations.
```bash
docker compose run web rails db:drop
docker compose run web rails db:create
docker compose run web rails db:migrate
```

### 2. Import the file

Make sure that the owner of the tables is the postgres user that you want to use. 

Open the sql file and search for "owner" (case insensitive). You should see declarations like `OWNER TO [user name]` or `Owner: [user name]`. Update this to match the super user you want to use.

The variable names for this command are explained in greater detail [above](#container-name).
```bash
docker exec -i [container-name] psql -U [db-user] [db-name] < [file-name].sql
```

When you'll import, you'll see some errors saying "table already exists". That's expected since we ran the migration first. If you see other errors, you should look into them.

<br>

## Troubleshooting
### `ERROR:  role "postgres" does not exist` when importing
If you get this error when importing, it means that the database you're importing uses an owner that you don't have on your system. Make sure you did the first part of the [Import the file](#2-import-the-file) step correctly.