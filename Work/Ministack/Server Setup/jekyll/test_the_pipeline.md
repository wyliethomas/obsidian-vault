# PXP Ministack Server Setup - Jekyll Test the pipeline

[Previous Step](./pipeline.md) - Pipeline

Now that the dev branch is set up to trigger a build when the dev branch is updated you can test an update in the feature branch and do a pull request.

Lets test a feature branch.

```bash
git checkout -b feature/test origin/staging
```

Make some innocuous change on the site, or something you can change back easily. Ex. Typo on a headline.

```bash
git commit -m "testing pipeline"
git push origin feature/test
```

Now you can go to GitHub and create a PR from ```feature/test``` -> ```dev```. Commit and merge the PR.

Then open the ```Actions``` tab in the repo and follow the deploy-dev script to make sure there are no errors in the build.


<br><br>

[Next Step](./tunnel.md) - Tunnel

