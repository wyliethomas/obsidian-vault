# PXP Ministack Server Setup - Jekyll Secrets & Variables

[Previous Step](./add_oauth_keys.md) - Add OAuth Keys

The next step is to add the Tailscale OAuth client and secret to the repo. This is basically a password for GitHub to gain access to our repo so treat it with care.

Under the same ```Settings``` tab in the repo you will want to select ```Secrets and variables``` in the left nav. And then select ```Actions``` in the dropdown.

<img src="../../assets/github_secrets.png" alt="image" width="550"/>

You will create 2 repository secrets with the following names. 

```bash
TS_OAUTH_CLIENT_ID
```

Paste the client ID you got from Tailscale.

```bash
TS_OAUTH_SECRET
```

Paste the secret you got from Tailscale.

Now add the SSH Private key

```bash
SSH_PRIVATE_KEY
```

And paste in the custom private key you made on the server.

Then add the user.

```bash
SSH_USER
```

It should be ```ubuntu```. But use the username that you are using on the remote server.

Finally you create the host.

```bash
TS_HOST
```

Paste the IP address of the remote server.

<br><br>

[Next Step](./clone_the_project.md) - Clone the project
