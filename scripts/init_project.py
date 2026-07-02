#!/usr/bin/env python3

import argparse
import subprocess
from pathlib import Path


DEFAULT_PLACEHOLDER = "TemplateProject"


def run(command, cwd):
    print(f"> {' '.join(command)}")
    subprocess.run(command, cwd=cwd, check=True)


def replace_in_file(path: Path, old: str, new: str):
    text = path.read_text(encoding="utf-8")

    if old in text:
        path.write_text(text.replace(old, new), encoding="utf-8")
        print(f"Patched {path}")


def main():
    parser = argparse.ArgumentParser(description="Initialize a new project from the template.")
    parser.add_argument("project_name", help="New project name, e.g. MyAudioTool")
    parser.add_argument("--from-name", default=DEFAULT_PLACEHOLDER, help="Existing placeholder/project name to replace")
    parser.add_argument("--remote", help="Optional new Git remote URL")
    parser.add_argument("--keep-remote", action="store_true", help="Do not remove existing origin remote")
    args = parser.parse_args()

    script_dir = Path(__file__).resolve().parent
    project_root = script_dir.parent

    project_name = args.project_name.strip()
    from_name = args.from_name.strip()

    if not project_name:
        raise RuntimeError("Project name cannot be empty.")

    if not from_name:
        raise RuntimeError("From-name cannot be empty.")

    if project_name == from_name:
        print("Project name is the same as the existing name. Nothing to rename.")
        return

    print()
    print("Template Project Initializer")
    print(f"Project root:  {project_root}")
    print(f"Existing name: {from_name}")
    print(f"New name:      {project_name}")
    print()

    files_to_patch = [
        project_root / "CMakeLists.txt",
        project_root / "README.md",
        project_root / "src" / "main.cpp",
        project_root / "scripts" / "build.sh",
        project_root / "scripts" / "rebuild.sh",
        project_root / "scripts" / "commit-push.sh",
        project_root / "scripts" / "build.ps1",
        project_root / "scripts" / "rebuild.ps1",
        project_root / "scripts" / "commit-push.ps1",
    ]

    for path in files_to_patch:
        if path.exists():
            replace_in_file(path, from_name, project_name)

    print("Project files renamed.")

    if not args.keep_remote:
        result = subprocess.run(
            ["git", "remote", "get-url", "origin"],
            cwd=project_root,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )

        if result.returncode == 0:
            run(["git", "remote", "remove", "origin"], project_root)
            print("Removed template origin remote.")

    if args.remote:
        run(["git", "remote", "add", "origin", args.remote], project_root)
        print(f"Added new origin remote: {args.remote}")

    print()
    print("Done.")
    print()
    print("Next steps:")
    print("  git status")
    print("  git add --all")
    print(f"  git commit -m \"Initialize {project_name}\"")
    if args.remote:
        print("  git push -u origin main")


if __name__ == "__main__":
    main()