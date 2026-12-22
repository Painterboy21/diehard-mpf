# Die Hard MPF 0.81 runtime

The game source, MPF-GMC 1.0.1 add-on, pinned Python packages, and the tested
FAST taxi driver live in this repository. The `.venv` Python environment is
generated locally and excluded from Git.

On a Windows machine with Python 3.12, run `setup_mpf_runtime.ps1` from
PowerShell to create `.venv`. Then configure GMC's `executable_path` in
`gmc.cfg` (or a local GMC override) to point to this machine's
`.venv\Scripts\python.exe`. Keep `executable_args="-m mpf"`,
`mpf_args="-a"`, and `machine_path` pointed to the game folder.

The `mpf_runtime/fast_stepper.py` file is the exact driver from the real
machine's verified MPF 0.81 environment. It is copied over the standard
MPF FAST driver by the setup script. This machine's taxi homing was physically
tested with that driver and `config/config.yaml`'s clockwise setting. Recheck
taxi homing on any other wiring or controller before allowing a full move.

Godot 4.8 is installed separately. The local desktop launcher may need its
Godot executable path adjusted on another PC.
