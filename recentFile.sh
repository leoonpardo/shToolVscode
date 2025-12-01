#!/usr/bin/env bash

# Archivo donde VS Code guarda el historial de archivos recientes
VSCODE_STATE="$HOME/.config/Code/User/globalStorage/state.vscdb"

# Archivo temporal
TMP_JSON="/tmp/vscode_recent.json"

# Extraer la lista de archivos recientes
sqlite3 "$VSCODE_STATE" "SELECT value FROM ItemTable WHERE key='history.recentlyOpenedPathsList';" > "$TMP_JSON"

# Mostrar fzf con los archivos recientes
FILE=$(jq -r '.entries[].fileUri // .entries[].folderUri' "$TMP_JSON" \
    | sed 's/file:\/\///' \
    | fzf --height 40% --reverse --border --prompt="Archivos recientes > ")

# Si no seleccionó nada, salir
[ -z "$FILE" ] && exit

# Abrir el archivo en VS Code
code "$FILE"
