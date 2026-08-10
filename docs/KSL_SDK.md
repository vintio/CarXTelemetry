# KSL SDK Notes

CarXTelemetry is implemented as a KSL **mod**, not an extension. A mod changes
or extends the game; an extension integrates a game or service with KSL itself.

## Installed SDK

The official [`trbflxr/ksl_sdk`](https://github.com/trbflxr/ksl_sdk) repository
is pinned as the `external/ksl-sdk` Git submodule. Important paths are:

- `sdk/API/KSL.API.dll` — required KSL API reference.
- `sdk/API/KSL.API.xml` — IDE documentation for the API.
- `sdk/API/0Harmony.dll` — optional Harmony support.
- `sdk/example/dependencies/UnityEngine.CoreModule.dll` — example Unity reference.
- `sdk/maykr.exe` — packages a developer DLL as a distributable `.ksm`.
- `sdk/example/ExampleMod` — canonical project and lifecycle example.

## Project Requirements

- Build a class library targeting .NET Framework 4.7.2 and Any CPU.
- Derive the entrypoint from `KSL.API.BaseMod`.
- Add `[KSLMeta("CarXTelemetry", "major.minor.patch", "vintio")]`.
- Use Unity lifecycle methods such as `Start`, `Update`, and `OnDestroy`.
- Reference `KSL.API.dll` and the target game's
  `UnityEngine.CoreModule.dll`; use the game assembly when its version matters.
- Package release builds with Maykr and the registered mod's private `.kmc`
  build key. Never commit that key.

## Local Development

KSL developer mode can load a test build from a ZIP archive placed in the
game's `kino/dev` directory:

```text
Steam/steamapps/common/CarX Drift Racing Online/kino/dev
```

Use this path for rapid local testing. Maykr and the private `.kmc` key are
needed for distributable `.ksm` releases, not for every development build.
The ZIP creation and deployment step will be automated once the mod project
and its final archive layout are in place.

## Updating the SDK

```powershell
git submodule update --init --recursive
git -C external/ksl-sdk pull --ff-only
git add external/ksl-sdk
```

Review API and example changes before committing a new pinned SDK revision.
