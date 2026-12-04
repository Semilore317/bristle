# Bristle
Bristle is a CLI written in Bash for finding and cleaning up artifacts and build files that show up across projects

## Description
I tend to have a bunch of dev projects laying around and over time the build directories and caches
start taking a bit of space.
Since most of these can be regenerated, I wanted a way to find them, see how much space they take up
and remove them without having to go through each project manually.

## What it does
- Recursively scans directories for build artifacts and caches
- Reports how much space the artifact takes up and total disk usage
- Removes eligible artifacts and caches after confirmation

These are the artifacts Bristle currently looks for:

| Ecosystem | Artifact |
| :--- | :--- |
| JavaScript / TypeScript | `node_modules` |
| CMake | CMake build directories |
| Python | `__pycache__` |
| Maven | `target` |
| Gradle | `build` |
| .NET | `bin`, `obj` |
| Rust | `target` |

# Getting started
## Requirements
  Bristle is intended for Linux... might add Windows support later
  - Bash 4.4 (or newer)
  - GNU Coreutils (for mkdir, install etc)
  - GNU Findutils (for find)
  - util-linux (for findmnt)
  - Git (for cloning the repo)

  Most linux distros already come with the stuff needed to run Bristle so you don't have to worry about the requirements

## Installation
```bash
 git clone https://github.com/Semilore317/bristle.git
cd bristle
./install.sh
```
This installs Bristle to ~/.local/bin so you don't need sudo
If that directory isn't on your PATH, add this to your shell config (.bashrc or .zshrc)
```bash
export PATH="$HOME/.local/bin:$PATH"
```
You could also run that in your current terminal to add it temporarily

## Using Bristle
I'd recommend starting with a dry run to see what bristle would remove
```bash
bristle clean --dry-run ~/projects
```

If you just want to see what artifacts are present and how much space they're taking up:
```bash
bristle scan ~/projects
```

To actually remove the eligible artifacts:
```bash
bristle clean ~/projects
```

You'll be shown the cleanup candidates and asked to type `yes` before anything is removed

If you don't specify a directory, Bristle uses your current working directory
You can also exclude specific directories:
```bash
bristle scan --exclude vendor ~/projects
```

or exclude multiple directories:
```bash
bristle clean --dry-run --exclude vendor --exclude "old projects" ~/projects
```

Exclusions match directory names exactly. Bristle also has a set of built-in exclusions for
directories like .git, .vscode, .cache and .config

For the full command usage:
```bash
bristle --help
```

## Uninstalling
```bash
rm -- "$HOME/.local/bin/bristle"
```

# Design decisions
I decided to make the criteria for cleaning up an artifact stricter than the criteria for discovering one.

For example, finding a directory called target next to a Cargo.toml is enough for Bristle to report it as a Rust artifact, but it also looks for a CACHEDIR.TAG file before considering it for removal.

Similarly, Gradle's build and .NET's bin directories are currently only reported during scans.

As a result, it's up to the user to review the dry run before cleaning up a directory.

# Current limitations
Bristle relies on directory names and certain files to identify artifacts. It doesn't actually interact with the build systems themselves, so it might miss artifacts in unconventional project layouts.
Cleanup is permanent and there's no undo mechanism. If a cleanup fails halfway through, previously removed directories won't be restored.
Always review the dry run before cleaning up a directory.