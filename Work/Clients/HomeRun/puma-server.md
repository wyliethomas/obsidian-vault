## Check if Puma is running
First, move to project directory

Then, grep for puma processes
```bash
ps aux | grep puma
```

## Start Puma in Production mode
```bash
puma -p 3050 -e production -d
```