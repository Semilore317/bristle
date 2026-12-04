#!/usr/bin/env bash

# locate source file
source_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P) || exit 1
install_dir="$HOME/.local/bin"

if [[ ! -f "$source_dir/bristle" ]]; then
	printf '%s\n' 'Error: bristle executable not found.' >&2
	exit 1
fi

# create the installation directory
mkdir -p -- "$install_dir" || exit 1

# installing the executable
install -m 755 -- "$source_dir/bristle" "$install_dir/bristle" || exit 1

printf 'Bristle installed successfully at %s\n' "$install_dir/bristle"

# check path
if [[ ":$PATH:" != *":$install_dir:"* ]]; then
	printf '%s\n' 'Warning: installation directory is not on PATH.'
	printf '%s\n' 'Add the following to your shell configuration:'

	# print the command literally for the user's shell configuration
	# shellcheck disable=SC2016
	printf '%s\n' 'export PATH="$HOME/.local/bin:$PATH"'
fi
