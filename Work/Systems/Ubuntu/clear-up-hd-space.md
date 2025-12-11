# Clear Up HD Space
### Table of Contents
1. [Check usage](#check-usage)
2. [Check largest files in a directory](#check-largest-files-in-a-directory)
3. [Get rid of old apps not in use](#get-rid-of-old-apps-not-in-use)
4. [Clear Apache logs](#clear-apache-logs)
5. [Clear MySQL bin logs](#clear-mysql-bin-logs)
6. [Clear old systemd logs](#clear-old-systemd-logs)
7. [Clear old snaps](#clear-old-snaps)

<br>
In no particular order, these are steps and commands I run to help make room on a server. Some of these commands require at least a little disk space so if your HD is super full, you will need to throw out some older files or at least files you can recover later to make some room.
<br>

## Check usage
Run this command:
```bash
df -h
```
<br>You will see something like this. You are interested in /dev/root.
```bash
Filesystem      Size  Used Avail Use% Mounted on
/dev/root       7.6G  7.4G  254M  97% /
tmpfs           3.9G     0  3.9G   0% /dev/shm
tmpfs           1.6G  888K  1.6G   1% /run
tmpfs           5.0M     0  5.0M   0% /run/lock
/dev/xvda15     105M  5.3M  100M   5% /boot/efi
tmpfs           795M  4.0K  795M   1% /run/user/1000
```


## Check largest files in a directory
_Needs some head room on the HD to run_

Run this command:
```bash
du -ah /path/to/dir | sort -h -r | head -n 20
```

Good starting points would be the `/var`, `/tmp`, `/home`, and `/opt` directories.

## Get rid of old apps not in use
Run these commands:
```bash
sudo apt-get autoremove
sudo apt-get autoclean
sudo apt-get clean
```


## Clear Apache logs
Run these commands:
```bash
cd /var/log/apache2
sudo rm *.log
sudo rm *.log*
```

## Clear MySQL bin logs
_Must be Ubuntu 20.04 or higher

**Note: If you have MySQL root access, skip to #7**
1. `mysql --version`
2. `sudo systemctl stop mysql.service`
3. `sudo systemctl status mysql.service`
    + _(Should show shutdown complete)_
4. `sudo systemctl set-environment MYSQLD_OPTS="--skip-networking --skip-grant-tables"`
5. `sudo systemctl start mysql.service`
6. `sudo systemctl status mysql.service`
    + _(Should show active/running)_
7. `sudo mysql -u root`
8. `SHOW BINARY LOGS;`
9. `PURGE BINARY LOGS TO '[pick the second or third one down]';`
    + _(Ex: `PURGE BINARY LOGS TO 'webdb-bin.000349';`)_


## Clear old systemd logs
`/var/log/journal` is where all system logs are stored and they can accumulate quickly.

Run this command to see how much space is being taken up by systemd logs
```bash
sudo du -sh /var/log/journal
```

Clear logs older than specified timeframe ("s" (default), "m", "h", "days", "weeks", "months", and "years")
```bash
sudo journalctl --vacuum-time=3months
```


## Clear old snaps
Create a new file in user home called `remove_old_snaps`
```bash
vim remove_old_snaps
```

<br>Add this to the file:
```bash
#!/bin/bash
# Removes old revisions of snaps
# CLOSE ALL SNAPS BEFORE RUNNING THIS
set -eu
LANG=en_US.UTF-8 snap list --all | awk '/disabled/{print $1, $3}' |
    while read snapname revision; do
        snap remove "$snapname" --revision="$revision"
    done
```

<br>Update the file's permissions:
```bash
chmod +x remove_old_snaps
```

<br>Run the script
```bash
sudo ./remove_old_snaps
```
