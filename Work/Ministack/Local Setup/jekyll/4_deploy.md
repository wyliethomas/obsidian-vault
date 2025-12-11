# PXP Ministack Local Setup - Deploy Jekyll to Ministack

[Previous: Step 3: Preview on local ](./3_preview_on_local.md)

You have your local project to a point where you are ready to push it to the dev server and share it with the team for some QA.

## Create PR

You should be able to deploy to the dev server without the intervention of the admin. Simply create a PR from your feature branch and point it to the dev branch. 

> We intend for developers to be able to easily create, build and run projects on their local environments as well as our dev servers without the need of an admin.

If there are conflicts, go ahead and resolve them. When the commit is "mergable", then merge to dev. No need for admin approval.

After you merge to the dev branch, you should see the deploy action trigger and you can follow the build process to make sure the build completes successfuly.

Use the URL for your project that the admin provided to check your updates.

<br>

## Your first push to dev

It should be already to go, but if this is your first push to the dev server it's a good idea to double check with the admin.

You will know the dev server has been set up because the admin would have provided you with the URL for your project. 

If you don't have the URL or you have lost it, you can contact the admin to get it.

<br>

## Troubleshooting

### No deploy trigger

If you don't see the deploy trigger when you merge to the dev branch, there is a problem with the action and you will need to contact the admin to have them resolve the issue with the deploy action.

### CSS not working

It's likely that you dont have the trailing slash at the end of your URL in the browser. If your URL was for the ```pxp``` project your URL might look like ```glacier.tailf05e51.ts.net/pxp/```.
