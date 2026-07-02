ArchTech_ABTester

A cross-platform C++20 / CMake project template for Windows and macOS.

The purpose of this repository is to eliminate project setup time so that every new project starts with the same proven infrastructure. Rather than repeatedly configuring CMake, VS Code, Git, scripts, and platform-specific settings, this template provides a consistent starting point that allows development to begin immediately.

⸻

Goals

* Cross-platform development (Windows + macOS)
* Modern C++20
* Modern CMake
* VS Code support
* Consistent project structure
* Consistent Git workflow
* Consistent build workflow
* Easy project initialization
* Easy GitHub template usage

The philosophy is simple:

Build the infrastructure once. Reuse it forever.

⸻

Features

* C++20
* Modern CMake
* CMake Presets
* VS Code configuration
* Windows PowerShell helper scripts
* macOS Bash helper scripts
* Project initialization script
* Git ignore rules
* Line ending configuration
* Ready for GitHub Template repositories

⸻

Folder Structure

ArchTech_ABTester/
│
├── .vscode/
│   ├── settings.json
│   └── extensions.json
│
├── scripts/
│   ├── build.ps1
│   ├── rebuild.ps1
│   ├── commit-push.ps1
│   ├── build.sh
│   ├── rebuild.sh
│   ├── commit-push.sh
│   └── init_project.py
│
├── src/
│   └── main.cpp
│
├── CMakeLists.txt
├── CMakePresets.json
├── .gitignore
├── .gitattributes
└── README.md

⸻

Design Philosophy

This template treats CMakePresets.json as the single source of truth.

The scripts intentionally know as little as possible.

They do not know:

* generators
* compiler settings
* architectures
* build folders

Instead they simply execute a preset.

Scripts
     │
     ▼
CMakePresets.json
     │
     ▼
CMake

This means that if the build directory, compiler or generator changes, only one file needs to be modified.

⸻

CMake Presets

Current presets:

macos-arm64-debug
macos-arm64-release
windows-msvc-debug
windows-msvc-release

Using descriptive preset names makes projects easier to understand and keeps scripts platform independent.

⸻

VS Code

The project is configured for:

* CMake Tools
* Microsoft C/C++
* clangd (recommended)

Opening the project should automatically configure CMake.

⸻

Requirements

Windows

Required software:

* Visual Studio 2026 or newer
* CMake
* VS Code

Recommended VS Code extensions:

* CMake Tools
* C/C++
* clangd (optional)

⸻

macOS

Install:

xcode-select --install
brew install cmake ninja

Recommended VS Code extensions:

* CMake Tools
* C/C++
* clangd (optional)

⸻

Build Scripts

macOS

Incremental build

./scripts/build.sh

Clean rebuild

./scripts/rebuild.sh

Release

./scripts/build.sh Release

or

./scripts/rebuild.sh Release

⸻

Windows

Incremental build

.\scripts\build.ps1

Clean rebuild

.\scripts\rebuild.ps1

Release

.\scripts\build.ps1 Release

or

.\scripts\rebuild.ps1 Release

⸻

Git Helper Scripts

macOS

./scripts/commit-push.sh "Implemented Audio Decoder"

Windows

.\scripts\commit-push.ps1 "Implemented Audio Decoder"

⸻

Manual CMake Commands

Although the helper scripts should be used during normal development, the project can also be built manually.

macOS

Configure

cmake --preset macos-arm64-debug

Build

cmake --build --preset macos-arm64-debug

Run

./build/macos-arm64-debug/ArchTech_ABTester

⸻

Windows

Configure

cmake --preset windows-msvc-debug

Build

cmake --build --preset windows-msvc-debug

⸻

Creating a New Project

This repository is intended to be used as a GitHub Template Repository.

The recommended workflow is:

1. Click Use this template on GitHub.
2. Create the new repository.
3. Clone it.
4. Run the initialization script.
5. Build.
6. Begin development.

Example:

git clone https://github.com/<user>/MyProject.git
cd MyProject
python3 scripts/init_project.py MyProject \
    --remote https://github.com/<user>/MyProject.git

The initialization script performs the following tasks:

* Renames the CMake project
* Renames the executable target
* Updates README references
* Updates helper scripts
* Removes the template Git remote
* Optionally creates the new Git remote

⸻

Testing the Initializer

Example:

python3 scripts/init_project.py TestProject --keep-remote

Revert:

python3 scripts/init_project.py ArchTech_ABTester \
    --from-name TestProject \
    --keep-remote

⸻

Typical Development Workflow

Edit Code
    │
    ▼
Incremental Build
    │
    ▼
Run
    │
    ▼
Repeat
    │
    ▼
Commit & Push

For larger changes:

Edit
    │
    ▼
Clean Rebuild
    │
    ▼
Run
    │
    ▼
Commit & Push

⸻

Project Conventions

* C++20
* Modern CMake
* Four-space indentation
* CMake Presets drive all builds
* Build directories are never committed
* Helper scripts live in scripts/
* Platform-specific logic stays inside helper scripts
* Infrastructure should remain identical across projects whenever possible

⸻

Future Improvements

Potential additions to this template:

* Dependency bootstrap script
* vcpkg integration
* Conan integration
* JUCE variant
* Qt variant
* SDL variant
* Unit testing template
* GitHub Actions CI
* Doxygen
* clang-format
* clang-tidy
* pre-commit hooks

⸻

License

This template is intended as a reusable starting point for future projects.

Adapt and extend it to suit the needs of each project while keeping the underlying workflow consistent across repositories.