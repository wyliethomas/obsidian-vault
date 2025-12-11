# PXP Ministack Server Setup - Rails

You are attempting to set up a new Rails project on the MiniStack. This documentation only covers how to setup and deploy an existing Rails project on our Tailscale network. To review the local set up for Rails [go here]().

### Objective

This process is intended to make the development process easier for the developer durring the course of their day-to-day work on the project. The developer should be able to handle their own PRs and merges without an admin. The idea being that when their branch is merged to the dev branch, the deploy process is automated and they can go about their day without requiring an intervention from the admin.

> 💡 _**Remember**_ <br>
> It's important to remember that the dev server you are about deploy on is not a production supported server. It can go down or be changed anytime. Our local and dev environments should be very fluid and easy to rebuild at a moments notice.

Also, you will see some potentially questionable security practices in our process here. Because this is strictly a dev environment and its on our private Tailscale VPN I am ok with some of the risks taken here that we would never take in any staging or production environment. If you can find a better way to acheive the same results, Im all ears. 

And just so it is said. **Don't follow these methods when deploying the site to a staging or production environment**.


### Start Here

> :star: _**Hint**_: The following steps are a bit of a journey. Take your time, be thorough. Dont rush it.

**The developer should have already created a local project using the local setup guide and committed code to the repo.**

1. [Workflow](./workflow.md)
2. [Deploy keys](./deploy_keys.md)
3. [OAuth Keys](./oauth_keys.md)
4. [Secrets & Variables](./secrets_and_variables.md)
5. [Clone the project](./clone_the_project.md)
7. [.env](./environment.md)
8. [Production mode](./production_mode.md)
9. [Build the container](./build_the_container.md)
10. [Test](./test.md)
11. [Pipeline](./pipeline.md)

If there are issues with this process, you might need to confirm that the steps in local set up were followed properly.

