#!/usr/bin/env bash
set -euo pipefail

# build_macos.sh
# macOS build helper for GitRepositoryManager (PyInstaller)
# Creates a virtualenv (if missing), installs deps and PyInstaller, then builds a macOS app bundle

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$DIR"

VENV_DIR=.venv
PYINSTALLER_VERSION=5.13.2
APP_MAIN=git_repository_manager.py
EXE_NAME=GitRepositoryManager

if [ ! -d "$VENV_DIR" ]; then
  echo "Creating virtual environment in $VENV_DIR..."
  python3 -m venv "$VENV_DIR"
fi

# shellcheck source=/dev/null
source "$VENV_DIR/bin/activate"

echo "Upgrading pip and installing requirements..."
python -m pip install --upgrade pip
python -m pip install -r requirements.txt || true

echo "Installing PyInstaller (version $PYINSTALLER_VERSION)..."
python -m pip install "pyinstaller==$PYINSTALLER_VERSION"

echo
echo "Building (one-folder / directory mode - keeps app_data.json writable)..."
# On macOS and Linux use ':' as the add-data separator. This creates a dist/<name>/ folder.
pyinstaller --noconfirm --clean --name "$EXE_NAME" --windowed --add-data "app_data.json:." "$APP_MAIN"

if [ $? -ne 0 ]; then
  echo "Directory build failed. Exiting with non-zero status."
  exit 1
fi

echo
echo "Optional: build single-file executable (slower startup, not recommended if you need writable app_data.json)"
# Uncomment the next line to enable onefile builds
# pyinstaller --noconfirm --clean --onefile --name "$EXE_NAME" --windowed --add-data "app_data.json:." "$APP_MAIN"

echo
echo "Build complete."
echo "Directory build (one-folder): dist/$EXE_NAME/"
# macOS .app bundles may be created depending on flags; the executable will be inside the dist folder

echo
echo "Notes:" 
cat <<'NOTES'
- This script creates a virtual environment in .venv and installs packages there.
- Use the directory (onedir) build to keep app_data.json next to the executable so the app can write settings.
- To codesign the produced app or binary, use the "codesign" tool or set signing options in a PyInstaller spec file.
  Example (ad-hoc signing):
    codesign --deep --force --verbose --sign - dist/$EXE_NAME/$EXE_NAME
  For distribution on macOS (notarization), follow Apple's notarization flow.
- If you prefer to use the included PyInstaller spec file, run:
    pyinstaller GitRepositoryManager.spec
NOTES
