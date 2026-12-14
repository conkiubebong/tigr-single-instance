# Locking

```tigr
import single_instance

def main() -> None:
    if not single_instance.acquire("my-company-my-app"):
        print("already running")
        return
    print("first instance")
    # ... run the application ...
    single_instance.release()

main()
```

## `acquire(app_id: str) -> bool`

Returns `True` when this process now holds the lock for `app_id`. The lock is held until `release()` or until the process ends.

Returns `False` when the lock is already held, and also when it could not be created or opened (for example a lock that belongs to another user). A second `acquire` of the same `app_id` in the same process returns `False` and leaves the first lock in place.

`True` refers to the lock only. If the pipe or socket used for [forwarding](forwarding.md) cannot be created, `acquire` still returns `True`.

Use a stable ASCII name such as `"my-company-my-app"`, without `/` or `\`.

| | Windows | Linux |
|---|---|---|
| Lock | mutex `Global\<app_id>` | `flock` on `/tmp/<app_id>.lock` |
| Forwarding channel | pipe `\\.\pipe\<app_id>` | abstract-namespace socket named `<app_id>` (first 107 bytes) |

The Linux lock file stays in `/tmp` after release. It is the `flock` on it that matters, not whether the file exists.

## `release() -> None`

Releases the lock and closes the forwarding channel. It does nothing if this process holds no lock.

The module keeps one lock per process, so use one `app_id` per program.
