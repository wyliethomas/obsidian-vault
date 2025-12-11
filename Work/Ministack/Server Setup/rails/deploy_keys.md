# PXP Ministack Server Setup - Rails - Deploy Keys

[Previous: New Workflow](./workflow.md)

Because github doesnt allow a pub key to be used on multiple repos, you will need to genereate new ssh keys from the Ministack server to add to the repos deploy keys.

### SSH into the server

```bash
ssh ministack
```

```bash
ssh [server name]
```

### Generate a new SSH key

```bash
cd ~/.ssh
```

```bash
ssh-keygen -f [custom-name]
```

```bash
chmod 600 ~/.ssh/[custom name].pub
```

Next, you will need to make sure the new key is added to the Authentication Agent on the Ubuntu server.

```bash
eval "$(ssh-agent)"
```

```bash
ssh-add ~/.ssh/[custom name]
```

You are ready to add the pub key to the repo.

```bash
cat ~/.ssh/[custom name].pub
```

Copy the public key to your clipboard and head over to GitHub.


### Add pub key to GitHub

In the repo on GitHub you can select the ```Settings``` tab and then ```Deploy keys``` in the left nav.

<img src="../../assets/deploy_keys.png" alt="image" width="550"/>

Add a new key. Make the name relative to the project and then paste the key in the text area and save it.

<br><br>

[Next Step](./oauth_keys.md) - OAuth & Auth Keys

