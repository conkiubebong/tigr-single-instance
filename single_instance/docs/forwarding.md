# Forwarding data

The first instance calls `recv`; a later instance calls `send`. The program below does both. Start it once, then start it again with arguments from another terminal. Send `quit` to stop the first one.

```tigr
import single_instance
import sys

def main() -> None:
    app_id: str = "my-company-my-app"
    if not single_instance.acquire(app_id):
        if not single_instance.send(app_id, " ".join(sys.argv[1:])):
            print("could not reach the running instance")
        return
    while True:
        data: str = single_instance.recv(i64(-1))
        if data == "quit":
            break
        print("forwarded: " + data)
    single_instance.release()

main()
```

On Windows, keep the first instance inside `recv` when others may start, and see [the limitations](platforms.md) first. The argument forwarding in this example needs `sys.argv`, see [Linux](platforms.md#linux-x64).

## `send(app_id: str, data: str) -> bool`

Writes `data` as UTF-8 to the first instance. Call it after `acquire` returned `False`. Returns `False` when the channel cannot be opened or the write fails. `True` means the bytes were written, not that the first instance read them.

Send a non-empty string: `recv` also returns `""` for failures.

## `recv(timeout_ms: i64) -> str`

Waits for one sender and returns what it wrote. Only the first instance can call it. The argument must be an `i64`: write `i64(1000)`, a plain `1000` does not compile.

- Windows: waits up to `timeout_ms` milliseconds; `i64(-1)` waits without limit.
- Linux: the timeout is ignored and the call blocks until a sender connects.

Returns `""` on timeout or error. One call performs one read of at most 65536 bytes, so keep messages short.
