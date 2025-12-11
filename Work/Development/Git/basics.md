# Git Basics
**This document is intended for those who are less familiar with git or who could use a refresher.**

Git is a very powerful tool for version control. The vast majority of the software development world (including PXP) uses git or a similar tool to handle version control in their code. If you are frequently working with developers and contributing to their code base in any way, Git is an important tool to understand.

By following a strict Git workflow, you can ensure that your work doesn’t override someone else’s and vice versa. 

In this demo, we will show you the basics of Git. To follow PXP's git workflow, go [here](../onboarding/git-workflow.md) to learn more. If you are collaborating on a project with us, it is important that all parties follow the same steps so they don’t override each other.

If you’ve already gone through the step-by-step, jump down to our TLDR for a quick reminder of what each command does and what a basic workflow should look like.

_NOTE: This demonstration assumes that you already have git installed on your computer, and you already have access to the repository._

[TLDR;](#git-basics---tldr)

<br>

## 1. Clone the Repository
To be able to work in any repository, you first need to download the project files. In Git, this is known as “cloning”. 

Git repositories can be managed using services like GitHub, GitLab, Bitbucket, etc. In this example, we will demonstrate using the GitHub UI. There will be similar actions if you are using GitLab, Bitbucket, or another repository management software.

To clone a repository from GitHub, first navigate to the repository page. You will see a green button that says “Code.” If you click that dropdown, you will see options to clone the repository. Click the copy button to copy the repository address.

_NOTE: If you have not added a public key to your profile in GitHub, the SSH clone option will not work. You will either need to add a key to your profile or clone using the HTTPS method._

![Basics 1](./assets/basics1.png)

<br>

Next, open a terminal window on your computer and navigate to the directory you want to clone the repository to.

Use the command `git clone [repository address you copied]`

![Basics 2](./assets/basics2.png)

If you cloned the repository using the HTTPS method, you will need to enter the username and password you use for GitHub. If you cloned the repository using the SSH method, you shouldn’t need to do anything here.

<br>

## 2. Use the right branch

### What is a branch?
In Git, a “branch” is something that is used to fork a new change away from the existing, stable code in a primary branch. You can save your code to the new branch without affecting a stable branch. This way, if your change breaks something, it won’t affect the code in other branches until they’re merged.

### Which branch am I using?
First, you will need to navigate to the repository you just downloaded. Then, to check which branch you’re using, run the `git status` command:

![Basics 3](./assets/basics3.png)

In this case, we are on a branch named `master`. 

### Why use branches?
You probably don’t want to be making changes directly on the `master/main` branches. That is your production code. You’ll want to keep your changes separate until they’ve been tested and you’re ready to merge them.

You can create a new branch from any existing branch. In this demo, we are going to be branching off of `master`. This means that our new branch will have _everything_ from the master branch _plus_ our new changes.

### Creating a New Branch
#### 1. Pull down the latest updates
Before you create a new branch, you will need to make sure that your current branch has the latest code from the repository. If other developers are merging code to the branch you’re currently on, you may not have all of the newest changes downloaded to your machine - you will need to pull down the newest updates. 

To pull down the latest code from a repository, run `git pull origin [current branch name]`. For example, if you’re on the master branch, you should run `git pull origin master`. If you are on a branch called staging, you should run `git pull origin staging`. If you don’t pull down the branch you’re currently on, you may create merge conflicts or cause other issues in the repository. You can run `git status` to double check your branch name before you pull.

![Basics 4](./assets/basics4.png)

If you just cloned the repository, it’s unlikely you’ll see changes here; however, pulling before creating a new branch is always a good practice to follow.

#### 2. Create the branch
To create a safe branch to work on, run `git checkout -b [your branch name]`. In this demo, we’ll be making a change to the home page. The branch name we chose was `feature/update-homepage`.

![Basics 5](./assets/basics5.png)

Now, if you run `git status`, you’ll see that you are on your new branch:

![Basics 6](./assets/basics6.png)

<br>

## 3. Make your changes
Once you are on a new branch, you are safe to make your new changes. 

After your change(s) are finished, you can run `git status` to see which files have been changed. If you don’t see all of the files you changed, those files may not have been saved after you modified them.

![Basics 7](./assets/basics7.png)

You’ll see that the index.html file is now listed under “Changes not staged for commit”. This means that a change was detected in the file, but it hasn’t been added to the next commit yet.

## 4. "Commit" your changes
### What is a commit?
In Git, when you “commit” your code, you are saving your changes to your branch.

### Stage changes for a commit
Before you can save your changes to your branch (or “commit” them), you have to designate which changes are a part of this commit. To add files to your commit, use the command `git add [name of changed file]`

If you have many changed files, adding one file at a time to the commit can feel tedious. To stage all changed files for commit, use the command `git add .`

The period at the end of that command means “all changed files” or “everything”. 

If you run `git status` after you add files to the commit, you will see that those files will be listed under “Changes to be committed” and the file names will be green.

![Basics 8](./assets/basics8.png)

### Make a commit
Once your files are staged for your next commit, you are ready to save them to the branch. To do this, run the command `git commit -m “[put your commit message here]”`

Your commit message should be a quick note about what your change is for. For example it could be something like “Added GTM script to header” or “Fixed a typo on the home page”, etc. In this case, our commit message will be “Add demo text to home page.”

![Basics 9](./assets/basics9.png)

If you run git status again, you will see that there are no new changes that need to be staged for a commit.

![Basics 10](./assets/basics10.png)

## 5. Push your changes to the repository
Now that you have committed your work, you still need to get those changes from your computer up to the repository. The online repository doesn’t know about your commits until you push them. You will push the entire branch to the repository. To do this, run the command `git push -u origin [your branch name]`

In our case, we will run `git push -u origin feature/update-homepage`. You should see a success message similar to this:

![Basics 11](./assets/basics11.png)

## 6. Make a Pull Request
A pull request (or PR) is a request to merge your changes into a different branch. This gives someone else (usually the administrator of the repository) the chance to review your code before updates are made to a potentially sensitive branch. In our case, where we’re wanting to merge back to the master branch, we are definitely operating with a sensitive branch.

If the repository administrator approves your code, they will handle the merge. All you have to do is make the request to merge.

If you go back to the repository page in GitHub, you might see a notice that a branch had a recent push. If you don’t, that’s okay. We’ve found that this notice can be finicky sometimes.

![Basics 12](./assets/basics12.png)

If you see the message, you can just click the green “Compare & pull request” branch. If not, you will need to click the “Pull requests” tab at the top of the page and then click “New pull request”.


![Basics 13](./assets/basics13.png)

You will then need to designate the branch you are going _from_ and the branch you want to merge _to_. The ‘base’ branch (yellow box) is the branch you want to merge _to_. In our example, ‘master’ is our base branch. The ‘compare’ branch (purple box) is the branch we made our changes in - the ‘feature/update-homepage’ branch.

![Basics 14](./assets/basics14.png)

Before you create the pull request, you can review the changes yourself. If you scroll down, you will see the commit(s) and the changes you made.

![Basics 15](./assets/basics15.png)

Once you have reviewed your pull request, you can create it by clicking the “Create pull request” button. You will see a page like this. It will allow you to name the pull request and add a description if you would like. Sometimes it is helpful to show screenshots of your change if possible, or a longer description of what you did. Once you are satisfied with your title and description, you can click the “Create pull request” button to create the PR.

![Basics 16](./assets/basics16.png)

Once your PR has been created, you will be able to review it. If you see a green outline around the PR section, that means there are no conflicts with the base branch. If you see a gray or red outline, that means there are conflicts.

![Basics 17](./assets/basics17.png)

If there are no conflicts in your PR, your work is done! Just let the repository administrator know that there is a PR waiting for them. They will likely let you know once it has been merged and is ready for testing.

# Git Basics - TLDR
## Commands
| Task | Command |
|------|---------|
| Clone an online repository to your computer | `git clone [repository address]` |
| Show what branch you’re on and what changes have not yet been committed. | `git status` |
| Pull down the latest updates of a branch | `git pull origin [current branch name]` |
| Create a new branch | `git checkout -b [your branch name]` |
| Switch to a different (existing) branch | `git checkout [branch name]` |
| Add one changed file to a commit | `git add [file name]` |
| Add all changed files to a commit | `git add .` |
| Save your changes to your branch (make a commit) | `git commit -m “[your commit message]”` |
| Save your changes to the online repository (push your changes) | `git push -u origin [your branch name]` |

## Basic Workflow
1. Find out what branch you’re on
    + `git status`
2. Make a new branch
    + If you want to branch off of your current branch:
        + `git pull origin [current branch name]`
        + `git checkout -b [new branch name]`
    + If you want to branch off of a different branch:
        + `git checkout [different branch name]`
        + `git pull origin [different branch name]`
        + `git checkout -b [new branch name]`
3. Make sure you’re on your new branch now
    + `git status`
4. Make your changes
5. Save your changes to your branch
    + `git add .`
    + `git commit -m “[your commit message]”`
6. Push your branch to the online repository
    + `git push -u origin [your branch name]`
7. Make a PR. Point your branch to the branch you originally branched off of.

For PXP's git workflow, go [here](../onboarding/git-workflow.md).

