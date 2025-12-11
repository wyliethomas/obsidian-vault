# PXP Ministack Server Setup - Rails - Secrets and Variables

[Previous Step](./oauth_keys.md) - OAuth Keys

The next step is to add the Tailscale OAuth client and secret to the repo. This is basically a password for GitHub to gain access to our repo so treat it with care.

Under the same ```Settings``` tab in the repo you will want to select ```Secrets and variables``` in the left nav. And then select ```Actions``` in the dropdown.

<img src="../../assets/github_secrets.png" alt="image" width="550"/>

While you are in here, you will want to create the rest of the variables needed for deployment. You will need to create several repository secrets with the following names. 

| Secret | Source |
| ----------- | ----------- |
| TS_OAUTH_CLIENT_ID | Client ID from Tailscale OAuth |
| TS_OAUTH_SECRET | Secret from Tailscale OAuth |
| TS_AUTHKEY | Auth key from Tailscale Settings |
| TS_HOST | IP Address of dev server |
| SSH_PRIVATE_KEY | Custom private key made on server |
| SSH_USER | ubuntu |


> You might have paused at adding the SSH_PRIVATE_KEY. And you should. Im ok with the exposure for our private dev on our VPN. Don't do this if we are in a staging or prod environment. We're only using it so the temporary machine can SSH to the server.

<br><br>

[Next Step](./clone_the_project.md) - Clone the project
