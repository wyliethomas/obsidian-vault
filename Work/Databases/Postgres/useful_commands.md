# Useful Postgres commands
| Table of contents |
|-------------------|
| [Shell commands](#shell-commands) |
| [DB dump](#db-dump) |
| [DB import](#db-import) |

<br>

## Shell commands
Use this command to ender the Postgres shell:
```bash
psql -U [db-user] -h localhost
```
or this one if that doesn't work:
```bash
sudo -u postgres psql
```

| Objective | Shell command |
|-----------|---------------|
| List databases | `\l` |
| List users | `\du` |


### DB drop
```sql
sudo su - postgres
dropdb [database-name]
```
_Note: You can add the `--force` tag if the database won't drop._

### DB create
```sql
sudo su - postgres
createdb -O [database-user] [database-name]
```

## DB dump
| Variable  | Where to find it |
|-----------|------------------|
| `[db-user]` | In your `config/database.yml` file (for rails projects) |
| `[db-name]` | [Enter postgres shell](../postgres/useful_commands.md#shell-commands) and use `\l` to list db names |
| `[file]`    | The name of your output file (whatever you want) |

Run this command to get a database dump:
```bash
pg_dump -U [db-user] -h localhost [db-name] > [file].sql
```

## DB Import
| Variable  | Where to find it |
|-----------|------------------|
| `[db-user]` | In your `config/database.yml` file (for rails projects) |
| `[db-name]` | [Enter postgres shell](../postgres/useful_commands.md#shell-commands) and use `\l` to list db names |
| `[file]`    | The name of your output file (whatever you want) |

Run this command to import a sql file to the database:
```bash
psql -U [db-user] [db-name] < [file-name].sql
```
