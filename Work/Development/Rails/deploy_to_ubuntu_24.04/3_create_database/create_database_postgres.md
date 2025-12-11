# Create Database - Postgres

Previous Step - [Configure Server](../2_configure_server.md)

Change Database Method - [Create Database - MySQL](./create_database_mysql.md)

### Install Postgres server and libpq
```bash
sudo apt-get install postgresql postgresql-contrib libpq-dev
sudo su - postgres
```
```bash
createuser --pwprompt ubuntu
```

<br>

Replace `[PROJECT_NAME]` with the name of your project:
```bash
createdb -O ubuntu [PROJECT_NAME]
```

Exit the super user shell:
```bash
exit
```

<br><br>

Next Step - [Deploy Code](../4_deploy_code.md)