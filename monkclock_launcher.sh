#!/bin/bash
# Monk Clock GUI launcher.
# Follows symlinks so this can live in ~/.local/bin and still find the
# virtualenv and monkclock_gui.py next to the real script.
SOURCE="$0"
while [ -L "$SOURCE" ]; do
    DIR="$(cd -P "$(dirname "$SOURCE")" && pwd)"
    LINK="$(readlink "$SOURCE")"
    case "$LINK" in
        /*) SOURCE="$LINK" ;;
        *) SOURCE="$DIR/$LINK" ;;
    esac
done
SCRIPT_DIR="$(cd -P "$(dirname "$SOURCE")" && pwd)"
exec "$SCRIPT_DIR/venv/bin/python" "$SCRIPT_DIR/monkclock_gui.py" "$@"
