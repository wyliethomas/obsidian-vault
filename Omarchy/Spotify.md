---
tags:
  - Omarchy
---
# Fix scaling issue with Spotify
Sometimes electron apps dont scale right in Omarchy. This is how I was able to get it to look right.
### 1. Verify install and version

Double check version of spotify
```bash
which spotify
```

You should see something like `/usr/bin/spotify`.  
If so, continue below.

### 2. Launch with manual scaling (test)

Try running this in a terminal:
```bash
env -- GDK_SCALE=1 QT_SCALE_FACTOR=1 spotify
```

If it looks better, note the right values:

- `GDK_SCALE=1` = normal
    
- `GDK_SCALE=2` = 2× larger (for 4K)
    
- `QT_SCALE_FACTOR=1.25` = 25% zoom
    

You can play with these until it looks right.

### 3. Make the fix permanent

Edit Spotify’s desktop entry:
```bash
sudo nano /usr/share/applications/spotify.desktop
```

Find the line starting with:
```ini
Exec=spotify %U
```

Replace it with:
```ini
Exec=env GDK_SCALE=1 QT_SCALE_FACTOR=1 spotify %U
```

Then save it

### 4. (Optional) If still zoomed or tiny

Spotify also supports Chromium-based scale flags:
```bash
spotify --force-device-scale-factor=1.25
```

You can add that to the same `Exec` line if needed:
```ini
Exec=env GDK_SCALE=1 QT_SCALE_FACTOR=1 spotify --force-device-scale-factor=1.25 %U
```

