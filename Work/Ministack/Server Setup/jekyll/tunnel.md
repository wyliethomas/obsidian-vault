# PXP Ministack Server Setup - Jekyll Tunnel

[Previous Step](./test_the_pipeline.md) - Test the pipeline

NOTE: The ```[funnel-path]``` is what you want the URL to be after the root URL of the machine. For example, if you are on Glacier you could set a funnel-path like ```/pxp``` and have a URL like ```glacier.tailf05e51.ts.net/pxp```

```bash
sudo tailscale funnel --set-path=/[funnel-path] --bg 80
```

<br><br>

[Next Step](./setup_nginx.md) - Set up Nginx
