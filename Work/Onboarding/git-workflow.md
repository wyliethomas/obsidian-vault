# PXP's Git Workflow
If you're new to git, please read our [Git Basics](../git/basics.md) doc for help getting started.

PXP uses git to manage version control on all of our custom projects. We use the same tools mentioned above in a strict pattern to maintain consistency in our workflow.

Here’s the pattern.

1. Pull down the latest code from the main branch
2. Branch off of main with a feature or fix branch
    + A feature branch indicates that the changes are a new feature. Ex:
        + `feature/new-homepage-section`
    + A fix branch indicates that the code is intended to fix an existing problem. Ex:
        + `fix/product-page-typo`
    + This is purely for naming convention and there is no functional difference between the two types of branches.
3. Make your changes
4. Commit your code to your branch
5. Push your branch to the online repository
6. Make a PR in GitHub and point your branch to the Dev branch (if available). If there’s no Dev branch for the project, you can point it to the Staging branch.
7. Notify an admin that you have a PR that is ready for review.
8. An admin will review your code. If approved, they will merge it to Dev (or Staging). You will be notified when the deployment is complete. It is up to you to test your updates on the Dev or Staging site. If it is working as you expected, notify your reviewer that the updates are ready to move to the next phase of the deployment process.
    + If your updates are on Dev, they will go to Staging. If they are on Staging, the updates will be pushed to Production (main/master).
