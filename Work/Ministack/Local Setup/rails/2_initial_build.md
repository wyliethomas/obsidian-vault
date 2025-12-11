# PXP Ministack Local Setup - Rails Initial Build

[Previous: Start](./1_start.md)

When you have the following files set up properly, you can initialize your rails project like this:

```bash
docker compose run --no-deps web rails new . --force
```

It will generate a new Dockerfile. You will need to simply remove the newly generated Dockerfile.

```bash
rm Dockerfile
```
<br><br>

[Next Step](./3_add_gems.md) - Add Gems
