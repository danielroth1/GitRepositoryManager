# Building on macOS

This file documents how to build a macOS executable/app for GitRepositoryManager using the included `build_macos.sh` script.

Prerequisites

- macOS machine with Python 3.x installed (python3 on PATH)
- Xcode command line tools (for building native extensions when installing packages)
- Git (used by the application at runtime)

Quick build steps

1. Make the script executable (first time):

   chmod +x build_macos.sh

2. Run the build script:

   ./build_macos.sh

What the script does

- Creates (if needed) a virtual environment in `.venv`
- Installs or upgrades `pip`, `requirements.txt`, and a pinned `pyinstaller` version
- Runs `pyinstaller` in directory mode so `app_data.json` remains writable next to the app

Notes and tips

- Directory mode (default) produces `dist/GitRepositoryManager/` which contains the executable and bundled files.
- You can enable a single-file build by uncommenting the `--onefile` line in `build_macos.sh`. Single-file builds are slower to start and make writing adjacent files harder.
- To codesign the built app/binary use the `codesign` tool and, for distribution, follow Apple's notarization steps.
- If you'd like the same options as the provided `GitRepositoryManager.spec`, you may build using that spec:

  pyinstaller GitRepositoryManager.spec

Security/Signing

- For local testing ad-hoc signing is often sufficient:

  codesign --deep --force --verbose --sign - dist/GitRepositoryManager/GitRepositoryManager

- For App Store or Gatekeeper compliance you must sign with a valid Apple Developer ID and notarize the build.
