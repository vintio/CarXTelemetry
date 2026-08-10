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

The script builds the DLL, creates `build/packages/CarXTelemetry.zip`, and
deploys it to the configured `kino/dev` directory for loading by KSL Devtools.
