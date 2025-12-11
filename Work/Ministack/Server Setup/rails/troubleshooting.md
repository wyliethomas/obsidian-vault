# PXP Ministack Server Setup - Rails - Troubleshooting

[Previous Step](./pipeline.md) - Pipeline


### Git permission stopped working

There seems to be an issue with the Auth Agent. I think what might be happening is if there is an environment variable changed, the Auth Agent needs to be reset. You'll just need to add it again.

```bash
ssh-add ~/.ssh/[custom name]
```

<br><br>

### Port already in use

You might get a port already in use error. You will need to change your port numbers in your .env file and then run the command again.

You can use this command to find all of the ports currently in use.

```bash
sudo lsof -i -P -n
```


<br><br>


### Deploy permission or missing file

If you are getting permission errors or missing secrets. Make sure you have all of the necessary secrets attached to the repo.

<img src="../../assets/secrets.png" alt="image" width="350"/>

If you are getting a file not found error:

Double check the filename for the deploy scripts. Make sure the path and file name are correct.

If you are getting a merge conflict, make sure the remote server is on the dev branch and that there are no pending changes.

<br><br>
