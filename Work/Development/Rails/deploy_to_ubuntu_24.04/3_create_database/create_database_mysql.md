# Create Database - MySQL

Previous Step - [Configure Server](../2_configure_server.md)

Change Database Method - [Create Database - Postgres](./create_database_postgres.md)

### Install both the server and the client libraries
```bash
sudo apt-get install mysql-server mysql-client libmysqlclient-dev
sudo mysql_secure_installation
```
```bash
mysql -u root -p
```

```sql
CREATE DATABASE IF NOT EXISTS [PROJECT_NAME];
```
```sql
CREATE USER IF NOT EXISTS 'ubuntu'@'localhost' IDENTIFIED BY '[PASSWORD_HERE]'
```
```sql
CREATE USER IF NOT EXISTS 'ubuntu'@'%' IDENTIFIED BY '[PASSWORD_HERE]';
```
```sql
GRANT ALL PRIVILEGES ON [PROJECT_NAME].* TO 'ubuntu'@'localhost';
```
```sql
GRANT ALL PRIVILEGES ON [PROJECT_NAME].* TO 'ubuntu'@'%';
```
```sql
FLUSH PRIVILEGES;
```
```sql
exit
```

<br><br>

Next Step - [Deploy Code](../4_deploy_code.md)