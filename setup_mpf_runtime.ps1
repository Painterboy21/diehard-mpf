# Run after cloning this project, with Python 3.12 installed on Windows.
# GMC's executable_path must point to the resulting .venv\Scripts\python.exe.
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$venv = Join-Path $root '.venv'
$python = Join-Path $venv 'Scripts\python.exe'
$requirements = Join-Path $root 'requirements-mpf081.txt'
$override = Join-Path $root 'mpf_runtime\fast_stepper.py'
if (Test-Path -LiteralPath $venv) { throw "Environment already exists: $venv" }
foreach ($file in @($requirements, $override)) {
    if (-not (Test-Path -LiteralPath $file -PathType Leaf)) { throw "Missing file: $file" }
}
$base = & py -3.12 -c 'import sys; print(sys.executable)'
if ($LASTEXITCODE -ne 0 -or -not (Test-Path -LiteralPath $base -PathType Leaf)) {
    throw 'Install Python 3.12, then rerun this setup script.'
}
& $base -m venv $venv
if ($LASTEXITCODE -ne 0) { throw 'Python venv creation failed.' }
New-Item -ItemType File -Path (Join-Path $venv '.gdignore') -Force | Out-Null
& $python -m pip install -r $requirements
if ($LASTEXITCODE -ne 0) { throw 'MPF package installation failed.' }
$driver = Join-Path $venv 'Lib\site-packages\mpf\platforms\fast\fast_stepper.py'
if (-not (Test-Path -LiteralPath $driver -PathType Leaf)) { throw "MPF FAST driver missing: $driver" }
Copy-Item -LiteralPath $override -Destination $driver -Force
& $python -m py_compile $driver
if ($LASTEXITCODE -ne 0) { throw 'Taxi driver compilation failed.' }
& $python -m mpf --version
if ($LASTEXITCODE -ne 0) { throw 'MPF startup check failed.' }
Write-Host "Runtime created at $venv. Set your local GMC executable_path to $python"
