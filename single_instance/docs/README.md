# single_instance documentation

- [Locking](locking.md): `acquire` and `release`
- [Forwarding data](forwarding.md): `send` and `recv`
- [Platforms and known limitations](platforms.md)

## Running a program

The platform backend is a file in `single_instance/windows/` or `single_instance/linux/`. DaoMai does not pick the folder by itself, so pass the one for your target with `--path`. Without it the build fails with ``module `single_platform` not found``.

From clones of this repository and of `tigr-win32` (Windows only) next to your program:

```
daomai run --path tigr-single-instance --path tigr-single-instance/single_instance/windows --path tigr-win32 app.tg
```

For Linux x64:

```
daomai build --target linux-x64 --path tigr-single-instance --path tigr-single-instance/single_instance/linux app.tg -o app
```

With the module under `modules/tigr-single-instance/`, only the backend folder is needed: `--path modules/tigr-single-instance/single_instance/windows`.

The [module map](../MODULE_MAP.md) lists which file owns what.
