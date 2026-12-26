#!/usr/bin/env bash

# Link this Emacs configuration into the XDG config directory and
# install the systemd user service and desktop entry.
# Existing regular files are backed up with a .bak suffix; existing
# symlinks are replaced.

set -euo pipefail

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
EMACS_CONFIGURATION_FOLDER="${XDG_CONFIG_HOME:-$HOME/.config}/emacs"
SYSTEMD_USER_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user"
USER_DESKTOP_ENTRY_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/applications"

install_link() {
    local src="$1"
    local dest="$2"

    if [[ -L $dest ]]; then
        rm "$dest"
    elif [[ -e $dest ]]; then
        local backup="${dest}.bak"
        if [[ -e $backup || -L $backup ]]; then
            backup="${backup}.$(date +%Y%m%d%H%M%S)"
        fi
        mv "$dest" "$backup"
        echo "Backed up $dest to $backup"
    fi

    ln -s "$src" "$dest"
    echo "Linked $dest -> $src"
}

mkdir -p "$SYSTEMD_USER_DIR"
install_link "$SCRIPT_DIR/emacs.service" "$SYSTEMD_USER_DIR/emacs.service"

mkdir -p "$USER_DESKTOP_ENTRY_DIR"
install_link "$SCRIPT_DIR/emacsclient.desktop" "$USER_DESKTOP_ENTRY_DIR/emacsclient.desktop"

if [[ -e $HOME/.emacs || -L $HOME/.emacs ]]; then
    if [[ -e $HOME/.emacs.bak || -L $HOME/.emacs.bak ]]; then
        mv "$HOME/.emacs" "$HOME/.emacs.bak.$(date +%Y%m%d%H%M%S)"
    else
        mv "$HOME/.emacs" "$HOME/.emacs.bak"
    fi
    echo "Backed up ~/.emacs to ~/.emacs.bak"
fi

mkdir -p "$EMACS_CONFIGURATION_FOLDER/misc" "$EMACS_CONFIGURATION_FOLDER/personal"
install_link "$SCRIPT_DIR/early-init.el" "$EMACS_CONFIGURATION_FOLDER/early-init.el"
install_link "$SCRIPT_DIR/init.el" "$EMACS_CONFIGURATION_FOLDER/init.el"

if [[ ! -e $EMACS_CONFIGURATION_FOLDER/personal/custom.el ]]; then
    touch "$EMACS_CONFIGURATION_FOLDER/personal/custom.el"
fi

# Remove broken links left behind by files moved to misc/legacy/.
for link in "$EMACS_CONFIGURATION_FOLDER"/misc/*.el; do
    if [[ -L $link && ! -e $link ]]; then
        rm "$link"
        echo "Removed stale link $link"
    fi
done

for file in "$SCRIPT_DIR"/misc/*.el; do
    install_link "$file" "$EMACS_CONFIGURATION_FOLDER/misc/$(basename "$file")"
done
