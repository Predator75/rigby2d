# Validation

Test baseline: FNA integration commit 1f5e63aa99c1684e88d50a94cf585b18e0260fd6,
with the shared-renderer candidate layered on top. Windows, RTX 2060,
MonoGame DesktopGL 3.8.0.1641, FNA 26.12, .NET 8 test applications.

| Gate | Result in the local test campaign |
| --- | --- |
| Shared CPU suite | 141,133 checks on each framework |
| Dynamic and resident GPU gate | FNA D3D11 39, MonoGame HiDef 39, Reach 38 |
| RGBA8 regression captures | 36 exact comparisons against the previous candidate (8,294,400 pixels) |
| Official rig and scene captures (earlier candidate) | 20 exact frames per DesktopGL profile vs FNA D3D11 |
| Debug, multipage, nonseekable stream | 10 checks per tested profile/driver |
| VB.NET Strict On | 14 checks including perspective and resize, also from local NuGet packages |
| Device recreation | Two sequential devices, dynamic and resident paths |
| Shader smoke | 25 checks in each DesktopGL profile |
| WindowsDX | Effect compiled only; framework build and GPU gate pending |
| Linux/macOS, newer MonoGame, consoles | Not validated |

Numbers count assertions, not separate test methods. GPU results apply only to
the fixtures, devices and configurations tested. No claim is made for all
drivers or all assets. The two-device test is sequential, not concurrent.
CPU submission benchmarks exclude Present and GPU completion, so they are not
GPU frame times. Do not use the test package version as a general recommendation.

Run the shared CPU suite and optional GPU smoke executable:

```sh
dotnet run -c Release --project runtimes/monogame/Rigby2D.MonoGame.Tests
dotnet run -c Release --project runtimes/monogame/Rigby2D.MonoGame.GpuSmoke
dotnet run -c Release --project runtimes/monogame/Rigby2D.MonoGame.GpuSmoke -- --reach
```

The GPU smoke test uses synthetic geometry only. The broader local regression
harness uses official demo exports and is supplied separately for review.
CI proposals build and run the CPU suite; they do not prove GPU portability.
