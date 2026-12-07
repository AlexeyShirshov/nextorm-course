# AdventureWorks course database host

Prefer an already running demo server via ADVENTUREWORKS_CONNECTION (no extra database copy). If no server is available, this small .NET 10 console host compiles the original Nextorm example's DemoDatabase.cs directly from a local checkout, starts its Testcontainers SQL Server instance, verifies one table and keeps the container alive until Enter.

Upstream reference commit: [c724f1f](https://github.com/AlexeyShirshov/nextorm/commit/c724f1fb1b53d83399d8d395c77078bf7aa7c4d1). The host's package versions match that checkout's central package versions. Use that revision or verify compatibility when using a newer checkout.

## WSL + Podman

From the course repository root, with the Nextorm repository checked out separately:

```bash
export NEXTORM_SOURCE_ROOT=/absolute/path/to/nextorm
export DOCKER_HOST=unix:///mnt/wsl/podman-sockets/podman-machine-default/podman-user.sock
dotnet run --project shared/Database/adventureworks/Host -- --show-connection
```

PowerShell with a working Docker-compatible socket:

```powershell
$env:NEXTORM_SOURCE_ROOT = 'C:\path\to\nextorm'
dotnet run --project shared/Database/adventureworks/Host -- --show-connection
```

The optional --show-connection prints the generated connection string including credentials; only use it outside recordings, in a private terminal. Copy it into ADVENTUREWORKS_CONNECTION in the terminal running episode demos (avoid saving credentials to files or history). With an external connection already set, upstream skips container creation. Otherwise the upstream provisioner downloads/restores the official backup on first use and reuses its named volume on later runs. Keep the host running throughout the demo. Do not run another SQL Server container against the same volume at the same time. Stop with Enter; external servers are not stopped.

Run [verify.sql](verify.sql) on the connected database using your SQL client. The host checks a real table but does not execute this whole script. The host and full SQL verification have not been run in the current planning environment; local build and execution are required before recording.
