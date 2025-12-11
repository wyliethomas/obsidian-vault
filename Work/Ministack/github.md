# PXP MiniStack - GitHub 

Our branch management is basic. There are a few simple rules to follow.

- We never work in main or staging
- We branch features from staging
- We point PRs to dev
- We resolve our own conflicts
- Never merge down (ie. main -> staging or staging -> dev)

> Our goal is to make it easy for the developer to set up their local environemnt and deploy to dev with minimal to no intervention from the admin.

## Branches


```
    |main
    |
    ^
    |\
    | \
    |  |staging
    |  |\
    |  ^ \
    |  |  -------->feature/[feature name]
    |  |\ 
    |  | \
    |  |  |dev
    |  |  |
    |  |  ^
    |  |  |\
    |  |  | \
    |  |  |  |<-----feature/[feature name]
    |  |  |  |
```

## Commit & push frequently

Since you are working in your own feature branch you should be able to commit and push to the repo very frequently. This will help our admin and project managers know what updates we can give the client without having to interupt the developer to get an update.

Your commit notes should be plain enough that an admin or project manager can read it easily and infer an udpate for the client.


## Conflicts

House rules are that if you push a conflict, you have to fix it. It would be in your best interest to be in frequent communication with other developers on the project in Slack so you can easily reach out if you need clarification on a conflict you are trying to resolve. DO NOT ask another dev to fix your conflict.


## Deployment

All of our dev environments should automatically deploy when there is a merge to the dev branch.

Deploying to ```staging``` or ```main``` will vary from project to project, depending on the client. Typically an admin will be responsible for a deployment to dev but you may be asked to help deploy to staging or main from time to time.


## Peer Review

When an update is ready to be reviewed, it will be merged into the ```dev``` branch. When this happens the deployment process will update the site on the ministack with the updates. Then you should notify the admin or project manager that the updates are on dev and ready for review.


