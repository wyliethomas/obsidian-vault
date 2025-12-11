# PXP Ministack Local Setup - Rails

You are looking to start a new rails project from scratch that you intend to run on the Ministack. It's similar to what you are used to with the addition of a few more docker related files that will be utilized on the dev server. Your local enviroment should be the same familiar workflow.

### Before you get started

There are a couple things you will need. First, you need to know how to set up and work within docker containers.

It's important to know that you will be operating in 2 different Docker containers and environments. You will be creating Docker files for both your ```local``` and ```dev``` environments.

Docker compose uses the ```docker-compose.yml``` file as a default configuration. You will be using ```docker-compose.override.yml``` as your local docker config along with ```Dockerfile.local```.

Because the ```.env``` file is in the ```.gitignore``` and there is no need to create multiple .env files. You will set up a new .env file on the dev server when you initialize the project on the dev server.

1. [Setup](./1_start.md)
2. [Initialze](./2_initial_build.md)
3. [Add some gems](./3_add_gems.md)
4. [Ready to work](./4_ready_to_work.md)
5. [Deploy to dev](./5_deploy_to_dev.md)
6. [Troubleshooting](./6_troubleshooting.md)
