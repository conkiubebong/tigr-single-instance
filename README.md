# tigr-single-instance

Single-instance guard for Tigr applications: prevent more than one copy from running and forward arguments from the second instance to the first.

Ported from the [`single-instance`](https://github.com/WLBF/single-instance) Rust crate (MIT).

## Install

```sh
daomai install tigr-single-instance
```

Dependency: `tigr-win32` (Windows x64). Verified targets: Windows x64, Linux x64.

## Usage

```tigr
import single_instance
import sys

if not single_instance.acquire("my-company-my-app"):
    # Already running — forward the command line to the first instance and exit.
    single_instance.send("my-company-my-app", " ".join(sys.argv[1:]))
    sys.exit(0)

# We are the first instance. Optionally receive forwarded args.
# data: str = single_instance.recv(i64(500))   # wait up to 500 ms

# ... run the app ...

single_instance.release()
```

## API

| Function | Signature | Description |
| --- | --- | --- |
| `acquire` | `(app_id: str) -> bool` | True = first instance; False = already running |
| `release` | `() -> None` | Release the lock and IPC resources |
| `send` | `(app_id: str, data: str) -> bool` | Forward data to the running instance |
| `recv` | `(timeout_ms: i64) -> str` | Receive forwarded data (first instance only); "" on timeout |

`app_id` must be a stable, filesystem-safe ASCII string (e.g. `"my-company-my-app"`).
Pass `-1` to `recv` to wait indefinitely.

## Platform backends

| Target | Lock mechanism | IPC mechanism |
| --- | --- | --- |
| Windows x64 | Named Mutex `Global\<app_id>` (kernel32) | Named Pipe `\\.\pipe\<app_id>` with overlapped I/O |
| Linux x64 | `flock(2)` on `/tmp/<app_id>.lock` | UNIX abstract-namespace socket `@<app_id>` |

## Test

```powershell
# Windows
daomai build tests\test_single_instance.tg --release --path . --path single_instance\windows --path ..\tigr-win32 -o out\test_si.exe
.\out\test_si.exe
```

## Origin

API and design ported from the [`single-instance`](https://github.com/WLBF/single-instance) Rust crate (MIT, Copyright (c) 2020 WLBF). No code was copied; the Windows and Linux backends were written from scratch against the Win32 and POSIX documentation.
