# tigr-single-instance

Ensure only one instance of an application runs at a time, and forward command-line arguments from later instances to the running one. Windows (named mutex + named pipe) and Linux (flock + UNIX domain socket). Port of the `single-instance` Rust crate.

## Install

```
daomai install tigr-single-instance
```

## Quick start

```tigr
import single_instance
import sys

if not single_instance.acquire("my-company-my-app"):
    # Another instance is running — forward args and exit.
    single_instance.send("my-company-my-app", " ".join(sys.argv[1:]))
else:
    # This is the first instance.
    # Optionally wait for forwarded args:
    data = single_instance.recv(1000)
    if data != "":
        print("forwarded:", data)

    # ... run the app ...

    single_instance.release()
```

## API

### `acquire(app_id: str) -> bool`
Try to become the single instance for `app_id`. Returns `True` when this process is first. The lock is held until `release()`.

`app_id` should be a stable ASCII string such as `"my-company-my-app"`. On Windows it becomes the name of a Global mutex and a named pipe; on Linux it becomes a lock file under `/tmp` and an abstract-namespace socket.

### `release() -> None`
Release the lock and all IPC resources. Safe to call even when `acquire` was never called.

### `send(app_id: str, data: str) -> bool`
Send `data` to the running first instance of `app_id`. Returns `True` when delivered. Call after `acquire` returned `False`.

### `recv(timeout_ms: i64) -> str`
Receive data forwarded by a second instance. Blocks up to `timeout_ms` milliseconds; pass `-1` to wait indefinitely. Returns `""` on timeout or error. Call only in the first instance.

## Platform support

| Platform | Status |
|----------|--------|
| Windows x64 | ✅ |
| Linux x64 | ✅ |
| Android ARM64 | ❌ |

## License
MIT or Apache-2.0 — see LICENSE files.
