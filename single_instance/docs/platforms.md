# Platforms and known limitations

| Target | Lock | Forwarding |
|---|---|---|
| Windows x64 | works | works while the first instance is waiting in `recv` |
| Linux x64 | works | works; `recv` has no timeout |
| Android | not supported | not supported |

Observed with DaoMai 0.2.7.

## Windows x64

- A `send` made before the first instance's first `recv` returns `True`, but the data is lost and every later `recv` in that process returns `""` at once. Call `recv` right after `acquire`.
- A `send` made between two `recv` calls, after one has received data, returns `False`. Retry it.
- When `recv` times out, the pending pipe connection is not cancelled although its buffer is freed. A later `recv` has worked in testing, but this is not memory safe.

## Linux x64

- `recv` ignores `timeout_ms` and blocks until a sender connects. A sender that arrives before `recv` is queued.
- In a native `linux-x64` build, `sys.argv` held only the program name, so the examples forward an empty string. Build the string you send some other way.
- `tests/test_single_instance.tg` blocks at its `recv` timeout check for the first reason.

## Troubleshooting

| Symptom | Cause |
|---|---|
| ``module `single_platform` not found`` | the backend folder is missing from `--path`, see [Running a program](README.md#running-a-program) |
| ``expected i64, found int`` | wrap the timeout: `recv(i64(1000))` |
