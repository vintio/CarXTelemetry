# CarXTelemetry

KSL mod for streaming live vehicle telemetry from CarX Drift Racing Online.

Development is in progress.

## Prerequisites

Clone the repository with its official KSL SDK submodule:

```powershell
git clone --recurse-submodules https://github.com/vintio/CarXTelemetry.git
```

The SDK is pinned under `external/ksl-sdk`. Personal KSL Maykr keys (`*.kmc`)
and machine-specific game paths must remain outside version control.

## Development build

Copy `CarXTelemetry.local.props.example` to `CarXTelemetry.local.props`, adjust
the local game paths, and run:

```powershell
.\scripts\build-dev.ps1
```

The script builds the raw developer DLL and deploys it one level below the
configured `kino/mods` directory. KSL permits developers to load raw DLL mods.

Release and updater testing is a separate workflow: Maykr first packages the
DLL as `.ksm`, then that build and any required files are placed in an
uncompressed ZIP for testing with KSL Devtools and publishing in a GitHub
release.
