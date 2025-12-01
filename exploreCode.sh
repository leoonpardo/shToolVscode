#!/bin/bash

# Carpeta desde donde iniciar nnn
START_DIR="${1:-$PWD}"

# Archivo temporal para recibir la selección
TEMP_FILE="$(mktemp)"

# Ejecutar nnn en xterm y guardar selección
xterm -fa "Monospace" -fs 18 -bg white -fg black \
      -e bash -c "
        cd \"$START_DIR\";
        nnn -p $TEMP_FILE
      "

# Leer selección
if [ -f "$TEMP_FILE" ]; then
    SELECTED=$(cat "$TEMP_FILE")
else
    SELECTED=""
fi

# Nada seleccionado
if [ -z "$SELECTED" ]; then
    exit 0
fi

# Si no es ruta absoluta → convertirla
if [[ "$SELECTED" != /* ]]; then
    SELECTED="$START_DIR/$SELECTED"
fi

# Abrir archivo en VS Code
code "$SELECTED"
