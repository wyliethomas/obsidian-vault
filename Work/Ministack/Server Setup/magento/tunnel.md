# PXP Ministack Server Setup - Magento Tunnel


NOTE: The ```[funnel-path]``` is what you want the URL to be after the root URL of the machine. For example, if you are on Sequoia you could set a funnel-path like ```/pxp``` and have a URL like ```sequoia.tailf05e51.ts.net/pxp```

```bash
sudo tailscale funnel --set-path=/[funnel-path] --bg 80
```

<br><br>

