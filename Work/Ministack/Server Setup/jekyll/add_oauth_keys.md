# PXP Ministack Server Setup - Jekyll Add OAuth Keys

[Previous Step](./add_tailscale_to_github.md) - Add Tailscale to GitHub

It's likely that there is already an OAuth client key you can use. Check Passquatch first. If you need to genereate a new key, continue with the rest of this step. 

In Tailscale you will need to go to ```Settings``` and in the left nav, click ```OAuth clients```. And then generate a new OAuth client with these scope settings.

| Scope | Permission |
| ----------- | ----------- |
| Device -> Core | Write |
| Keys -> Auth Keys | Write |

<img src="../../assets/oauth_permission.png" alt="image" width="e50"/>

<img src="../../assets/oauth_write.png" alt="image" width="350"/>

** NOTE: For write permissions you need to provite a tag. Use the tag:webserver tag.**

<br><br>

[Next Step](./secrets_and_variables.md) - Add Secrets & Variables

