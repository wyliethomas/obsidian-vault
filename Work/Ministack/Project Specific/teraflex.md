# Teraflex Magento - Dev
[https://teraflex.pxp-ministack.dev/](https://teraflex.pxp-ministack.dev/)

## Bring server back up
When the power drops on the ministack, the tunnel needs to be restarted when the server comes back on.

```bash
ssh ministack
```

```bash
ssh sequoia
```

```bash
sudo tailscale funnel --set-path=/teraflex-2025 --bg 80
sudo service nginx restart
```

