# MySQL Logs

## Dump binlog to file
```bash
sudo mysqlbinlog -u root -p --base64-output=DECODE-ROWS --verbose /path/to/logfile.000100 > statement_dump
```

_Ex: `sudo mysqlbinlog -u root -p --base64-output=DECODE-ROWS --verbose /var/lib/mysql/binlog.000898 > statement_dump`_

<br>

**⚠️ WARNING**

**Do not remove or edit log files in the `/var/lib/mysql/` directory. MySQL will cause big issues later on. Logs can be purged with the `PURGE BINARY LOGS TO '[logfile_name.000100]';` command.**
