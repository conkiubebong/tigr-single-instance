# Module map

## Capabilities

Distribution `tigr-single-instance` exposes `import single_instance`.

| Capability | Public API | Verified targets |
| --- | --- | --- |
| Single-instance lock | `acquire(app_id)`, `release()` | windows-x64, linux-x64 |
| Arg forwarding (send) | `send(app_id, data)` | windows-x64, linux-x64 |
| Arg forwarding (recv) | `recv(timeout_ms)` | windows-x64, linux-x64 |

## Source ownership

| File | Owns |
| --- | --- |
| `single_instance/__init__.tg` | Public API; re-exports from `single_platform` |
| `single_instance/windows/single_platform.tg` | `CreateMutexW`, `ReleaseMutex`, `CreateNamedPipeW`, `ConnectNamedPipe`, `DisconnectNamedPipe`, `CreateEventW`, `GetOverlappedResult`, `WriteFile`, `ReadFile` (single-instance context only) |
| `single_instance/linux/single_platform.tg` | `open`, `flock`, `socket`, `bind`, `listen`, `accept`, `connect`, `write`, `read` (single-instance context only) |

## Dependencies

- `tigr-win32` (Windows x64 target only): `win32.errors` and `win32.text`.
- No dependencies on Linux (uses libc directly).

Paths are relative to the repository root. Known differences between the targets: [docs/platforms.md](docs/platforms.md).
