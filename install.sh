#!/usr/bin/env bash
# Link the configuration in home/ into the home directory.
# An existing file or directory is moved aside before it is replaced.
set -euo pipefail

repo_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

link() {
    local path=$1
    local source="$repo_dir/home/$path"
    local target="$HOME/$path"

    if [[ -L $target && $(readlink "$target") == "$source" ]]; then
        echo "Already linked: $target"
        return
    fi

    if [[ -e $target || -L $target ]]; then
        local backup
        backup="$target.backup.$(date +%Y%m%d%H%M%S)"
        mv "$target" "$backup"
        echo "Moved: $target -> $backup"
    fi

    mkdir -p "$(dirname "$target")"
    ln -s "$source" "$target"
    echo "Linked: $target -> $source"
}

# Karabiner-Elements replaces karabiner.json when it saves the file, so
# link the whole directory instead of the file.
link .config/karabiner
