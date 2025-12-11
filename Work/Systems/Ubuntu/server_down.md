# Server down

Here are some things to try.

## Find when the server died
```bash
sudo dmesg -T | egrep -i 'killed process'
```


## Search the systemd logs
`journalctl`: View the entire journal.

`journalctl -b`: View log entries from the current boot.

`journalctl -u service_name`: View log entries for a specific service.

`journalctl -p err`: View error-level log entries.


You can also use this to search for killed processes
```bash
journalctl -p err | grep -i "killed process"
```

_`-i` is the case insensitive flag_
