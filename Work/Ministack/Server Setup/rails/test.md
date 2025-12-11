# PXP Ministack Server Setup - Rails - Test

[Previous Step](./build_the_container.md) - Build the container

You should be seeing the container running as a machine in Tailscale.

<img src="../../assets/machine_funnel.png" alt="image" width="750"/>

Tailscale will give you the full domain for your app. Open the machine in Tailscale and look for ```Full Domain```. 

> :bulb: PRO TIP: Wait a few minutes after the build. It takes Tailscale a minute to get the certbot run to get a new SSL installed.

Put that address in your brower and you should see your site.

If not, this is a good point to go back to the previous step and tail some logs to get some idea of where things went wrong.

<br>

[Next Step](./pipeline.md) - Pipeline

<br>

# Troubleshooting
## 502 Browser error
You should be able to check the log and see what error message you're getting. Run the `docker_nginx_log` alias (or the full command on the last page) to see what's error you're getting.

If it's a `failed to connect upstream` error, check the rails log (`docker_rails_log`) to see if there was an error in the build.

**Most of the time** it's been an issue with missing .yml files. Make sure you go back to [this step](./production_mode.md) to add those yml files. Then rebuild.

