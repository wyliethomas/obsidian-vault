# PXP Ministack Local Setup - Rails Ready To Work

[Previous: Add Gems](./3_add_gems.md)

You should be able to run all of your model and controller generate commands as usual using the docker container.

```bash
docker compose run web rails g model [model name]
```

Or

```bash
docker compose run web rails g controller [controller name]
```

And you can run your local environment as usual.

```bash
docker compose up
```

### Version control

By now you finally ready to start building your project on your local environment. Make sure that you follow our [GitHub guidelines](../../github.md) as you commit your code.

<br><br>

[Next Step](./5_deploy_to_dev.md) - Deploy to Dev
