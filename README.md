# perspective-armbuilder

Dockerfile which sets up a perspective dev environment.

## usage

```
docker build --platform linux/aarch64 . -t armbuilder && docker run armbuilder -ti armbuilder /bin/bash
```

then run `pnpm run setup`, `pnpm build` as desired.
