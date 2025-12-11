# Setting up new rails environment in Docker ( Automatic )

## 1. Download the rails seed script
If you don't already have a `~/.bash_scripts` directory, make one.
```bash
mkdir ~/.bash_scripts
```

Create the seed file
```bash
vim ~/.bash_scripts/rails_seed.sh
```
In the `rails_seed.sh` file that you just made, paste in the contents of the script [here](./assets/rails_seed.sh).

<br>

## 2. Prepare the script
1. Set up bash alias
```bash
echo "alias rails-seed=\"bash ~/.bash_scripts/rails_seed.sh\"" >> ~/.bashrc
source ~/.bashrc
```

2. Make sure the script is executable
```bash
chmod 700 ~/.bash_scripts/rails_seed.sh
```

<br>

## 3. Usage
Now you can run the `rails-seed` command from anywhere on your machine. Ex:

```bash
rails-seed [project name]
```

Only one argument is allowed - the project name. This is the name that your Docker container will be built with. To avoid conflicts, stick to using underscores and avoiding hyphens.

### How it works
**The script will create a project directory for you.** There are a ton of files that are generated for a Docker-Rails project. To avoid accidentally filling the wrong directory with all of these generated files, this creates a project directory and generates the files there.
