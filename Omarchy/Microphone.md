---
tags:
  - Omarchy
---
# Yeti Microphone issue

The yeti wants to be the output by default. Canceling out the system speaker, headphones or bluetooth. Here is the fix:

You will need to get the exact name of the device and change it from the one in the example below. You can get the exact name like this:
```bash
pw-cli ls Device
```

Create the directory (if it doesn’t exist):
```bash
mkdir -p ~/.config/wireplumber/wireplumber.conf.d
```

Create the config file:
```bash
nano ~/.config/wireplumber/wireplumber.conf.d/51-yeti-input-only.conf
```

Paste this **exactly** (note: no commas between top-level sections, but commas inside `{}` maps):
```ini
monitor.alsa.rules = [
  {
    matches = [
      { "device.name" = "alsa_card.usb-Blue_Microphones_Yeti_Nano_2120SG008S68_888-000444040606-00" }
    ]
    actions = {
      update-props = {
        # Try to force an input-only profile and stop auto-profile switching
        device.profile = "input:analog-stereo"
        api.acp.auto-profile = false
      }
    }
  },
  {
    matches = [
      # Disable any sink node created for the Yeti Nano
      { "node.name" = "~alsa_output.usb-Blue_Microphones_Yeti_Nano_2120SG008S68_888-000444040606-00.*" }
    ]
    actions = {
      update-props = {
        node.disabled = true
      }
    }
  }
]

```


A few notes:

- That `device.name` is exactly what you pasted from `pw-cli`:  
    `alsa_card.usb-Blue_Microphones_Yeti_Nano_2120SG008S68_888-000444040606-00`
    
- `device.profile = "input:analog-stereo"` tells PipeWire: “use the input-only profile for this card.”
    
- `api.acp.auto-profile = false` stops WirePlumber from deciding “hey, duplex looks nicer, I’ll pick that instead.”
    
- The second rule is a **hammer**: even if a sink node gets created for the Yeti, it’s immediately marked `node.disabled = true`, so it won’t show up as a valid output.

Restart the wireplumber
```bash
systemctl --user restart wireplumber
```



You can check the settings here:
```bash
wpctl status
```


