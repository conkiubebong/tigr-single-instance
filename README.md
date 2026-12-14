# tigr-single-instance

Keep only one instance of an application running, and forward data (for example command-line arguments) from a later instance to the first one. Windows x64 uses a named mutex and a named pipe; Linux x64 uses `flock` and a UNIX socket. Port of the `single-instance` Rust crate.

Read [the platform notes](single_instance/docs/platforms.md) before relying on forwarding: the two platforms behave differently.

## Install

```
daomai install tigr-single-instance
```

This command currently fails: the v0.1.0 release has no downloadable package. Until it does, clone this repository (and `tigr-win32` for Windows) and point `--path` at it, as shown in [Getting started](single_instance/docs/README.md#running-a-program).

## Quick start

```tigr
import single_instance
import sys

def main() -> None:
    app_id: str = "my-company-my-app"
    if not single_instance.acquire(app_id):
        # Another instance is running: hand it our arguments and exit.
        single_instance.send(app_id, " ".join(sys.argv[1:]))
        return
    # First instance. Wait up to 30 s for another one (Linux waits without limit).
    data: str = single_instance.recv(i64(30000))
    if data != "":
        print("forwarded: " + data)
    single_instance.release()

main()
```

```
daomai run --path tigr-single-instance --path tigr-single-instance/single_instance/windows --path tigr-win32 app.tg
```

## Imports

| Import | Gives | Page |
|---|---|---|
| `single_instance` | `acquire`, `release` | [Locking](single_instance/docs/locking.md) |
| `single_instance` | `send`, `recv` | [Forwarding data](single_instance/docs/forwarding.md) |

Full index: [single_instance/docs/README.md](single_instance/docs/README.md). Licence: [MIT](single_instance/LICENSE-MIT) or [Apache-2.0](single_instance/LICENSE-APACHE).
