# PXP Ministack Server Setup - Rails - OAuth & Auth Keys

[Previous Step](./deploy_keys.md) - Deploy Keys

There are two kinds of keys that you will need from Tailscale. In this step you will be getting both the OAuth Keys and the Auth Keys. You will need both sets of keys for the next step. 

### OAuth Keys

It's likely that there is already an OAuth client key you can use. 

> :bulb: Check [Passquatch](https://passquatch.com) first. If there is already a valid key skip to the [next](#auth-keys). 

In Tailscale you will need to go to ```Settings``` and in the left nav, click ```OAuth clients```. And then generate a new OAuth client with these scope settings.

| Scope | Permission |
| ----------- | ----------- |
| Device -> Core | Write |
| Keys -> Auth Keys | Write |

<img src="../../assets/oauth_permission.png" alt="image" width="e50"/>

<img src="../../assets/oauth_write.png" alt="image" width="350"/>

> :exclamation: NOTE: For write permissions you need to provite a tag. Use the tag:webserver tag.

<br><br>

### Auth Keys

We keep our keys in [Passquatch](https://passquatch.com) in the MiniStack group. Look for the key for the server you are on. For example, you will want the ```[server name]``` key. If there is a valid key, you can skip to the next step of [Secrets & Variables](./secrets_and_variables.md).

> :exclamation: IMPORTANT: The keys expire after 90 days so make sure the key is not expired.

If the key is expired, you will need to follow the next steps to create a new key.

Login to Tailscale and go to settings and then [keys](https://login.tailscale.com/admin/settings/keys). 

Click on Generate auth key

<img src="../../assets/gen_auth_keys.png" alt="image" width="550"/>

Make the key name ```[server name]```

Make sure reusable is enabled. Set the expiration date for 90 days. Leave Ephemeral and Tags disabled.

<img src="../../assets/image.png" alt="image" width="300"/>

Click Generate key

Update the Passquatch entry with the new key and expiration date

<br><br>

[Next Step](./secrets_and_variables.md) - Secrets & Variables
