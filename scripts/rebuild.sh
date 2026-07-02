
#!/bin/bash

set -e

CONFIGURATION="${1:-Debug}"

PRESET="macos-arm64-$(echo "$CONFIGURATION" | tr '[:upper:]' '[:lower:]')"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

BUILD_DIRECTORY="$PROJECT_ROOT/build/macos-arm64-$(echo "$CONFIGURATION" | tr '[:upper:]' '[:lower:]')"

EXECUTABLE_NAME="ArchTech_ABTester"

echo ""

echo "ArchTech_ABTester Clean Build"

echo "Configuration: $CONFIGURATION"

echo "Preset:        $PRESET"

echo "Project root:  $PROJECT_ROOT"

echo ""

cd "$PROJECT_ROOT"

if [ -d "$BUILD_DIRECTORY" ]; then

    echo "Deleting existing build directory..."

    rm -rf "$BUILD_DIRECTORY"

fi

echo "Configuring project..."

cmake --preset "$PRESET"

echo ""

echo "Building project..."

cmake --build --preset "$PRESET"

echo ""

echo "Build completed successfully."

EXECUTABLE_PATH="$(find "$BUILD_DIRECTORY" -name "$EXECUTABLE_NAME" -type f -perm +111 | head -n 1)"

if [ -z "$EXECUTABLE_PATH" ]; then

    echo "Warning: Build succeeded, but $EXECUTABLE_NAME was not found."

    exit 0

fi

echo "Executable:"

echo "$EXECUTABLE_PATH"

echo ""

read -p "Run ArchTech_ABTester now? [Y/N] " ANSWER

if [[ "$ANSWER" =~ ^[Yy]$ ]]; then

    "$EXECUTABLE_PATH"

else

    echo "Application was not started."

fi

