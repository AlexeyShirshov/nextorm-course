# AdventureWorks course database host

Prefer an already running demo server via ADVENTUREWORKS_CONNECTION (no extra database copy). If no server is available, this small .NET 11 console host uses a pinned, checked-in copy of the original Nextorm example's DemoDatabase.cs, starts its Testcontainers SQL Server instance, verifies one table and keeps the container alive until Enter.

Upstream reference commit: [c724f1f](https://github.com/AlexeyShirshov/nextorm/commit/c724f1fb1b53d83399d8d395c77078bf7aa7c4d1). The host's package versions match that checkout's central package versions. No separate Nextorm checkout or NEXTORM_SOURCE_ROOT environment variable is required. The imported source and its MIT license are in Host/. To update provisioning, synchronize DemoDatabase.cs with a specific upstream revision, update its source attribution and package versions if necessary, and verify against the existing volume.

## WSL + Podman

From the course repository root:

```bash
export DOCKER_HOST=unix:///mnt/wsl/podman-sockets/podman-machine-default/podman-user.sock
dotnet run --project shared/Database/adventureworks/Host -- --show-connection
```

PowerShell with a working Docker-compatible socket:

```powershell
dotnet run --project shared/Database/adventureworks/Host -- --show-connection
```

The optional --show-connection prints the generated connection string including credentials; only use it outside recordings, in a private terminal. Copy it into ADVENTUREWORKS_CONNECTION in the terminal running episode demos (avoid saving credentials to files or history). With an external connection already set, upstream skips container creation. Otherwise the upstream provisioner downloads/restores the official backup on first use and reuses its named volume on later runs. Keep the host running throughout the demo. Do not run another SQL Server container against the same volume at the same time. Stop with Enter; external servers are not stopped.

Run [verify.sql](verify.sql) on the connected database using your SQL client. The host checks a real table but does not execute this whole script. Building the host does not start a container or download a database. Only running it provisions AdventureWorks when no external connection is provided. Build and runtime verification are pending.
