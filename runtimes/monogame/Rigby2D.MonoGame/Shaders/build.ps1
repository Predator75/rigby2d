# SPDX-License-Identifier: MIT OR Apache-2.0
# Compile the common HLSL source with the existing MonoGame 3.8.0.1641 tool.
param([Parameter(Mandatory=$true)][string]$Mgfxc)
$ErrorActionPreference = 'Stop'
if (!(Test-Path -LiteralPath $Mgfxc -PathType Leaf)) { throw 'Pass the existing matching mgfxc.dll.' }
$source = Join-Path $PSScriptRoot '../../../fna/Rigby2D.FNA/Shaders/RigbySkeleton.fx'
foreach ($profile in @('OpenGL', 'DirectX_11')) {
    $out = Join-Path $PSScriptRoot "RigbySkeleton.$profile.mgfxo"
    & dotnet $Mgfxc $source $out "/Profile:$profile" '/Defines:RIGBY_MGFX=1'
    if ($LASTEXITCODE -ne 0) { throw "mgfxc failed for $profile" }
    Get-FileHash $out -Algorithm SHA256
}
