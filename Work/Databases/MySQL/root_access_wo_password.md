# MySQL root access without password
It goes without saying that this should exclusively be a "white hat" activity. Only used for accessing servers that we control, but have otherwise lost the root password.

_Must be Ubuntu 20.04 or higher_

```bash
mysql --version
```

```bash
sudo systemctl stop mysql.service
sudo systemctl status mysql.service
```
_(Should show shutdown complete)_

```bash
sudo systemctl set-environment MYSQLD_OPTS="--skip-networking --skip-grant-tables"
sudo systemctl start mysql.service
sudo systemctl status mysql.service
```
_(Should show active/running)_

```bash
sudo mysql -u root
```