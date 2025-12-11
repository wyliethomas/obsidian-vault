# Apache server down

Here are some things to try.

## Find when the server died
```bash
sudo dmesg -T | egrep -i 'killed process'
```
