#!/usr/bin/env bash
# Install the configuration in home/ into the home directory.
# An existing file or directory is moved aside before it is replaced.
set -euo pipefail

repo_dir=$(cd "$(dirname "$0")" && pwd)

backup_existing() {
    local target=$1
    local timestamp
    local backup
    local index=1
    timestamp=$(date +%Y%m%d%H%M%S)
    backup="$target.backup.$timestamp"
    while [[ -e $backup || -L $backup ]]; do
        backup="$target.backup.$timestamp.$index"
        index=$((index + 1))
    done
    mv "$target" "$backup"
    echo "Moved: $target -> $backup"
}

link() {
    local relative_path=$1
    local source="$repo_dir/home/$relative_path"
    local target="$HOME/$relative_path"

    if [[ -L $target && $(readlink "$target") == "$source" ]]; then
        echo "Already linked: $target"
        return
    fi

    if [[ -e $target || -L $target ]]; then
        backup_existing "$target"
    fi

    mkdir -p "$(dirname "$target")"
    ln -s "$source" "$target"
    echo "Linked: $target -> $source"
}

copy_file() {
    local relative_path=$1
    local source="$repo_dir/home/$relative_path"
    local target="$HOME/$relative_path"

    if [[ -f $target && ! -L $target ]] && cmp -s "$source" "$target"; then
        echo "Already installed: $target"
        return
    fi

    if [[ -e $target || -L $target ]]; then
        backup_existing "$target"
    fi

    mkdir -p "$(dirname "$target")"
    cp "$source" "$target"
    echo "Installed: $source -> $target"
}

# Karabiner-Elements replaces karabiner.json when it saves the file, so
# link the whole directory instead of the file.
link .config/karabiner

copy_file "Library/Application Support/Code/User/settings.json"
copy_file "Library/Application Support/Code/User/keybindings.json"
for snippet in "$repo_dir/home/Library/Application Support/Code/User/snippets/"*; do
    copy_file "Library/Application Support/Code/User/snippets/${snippet##*/}"
done
copy_file .vscode/argv.json
