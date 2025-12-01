#!/bin/bash

# Ruta fija donde está el ejecutable
TARGET_DIR="/home/octopus/Documents/rustApp/cpp"

xterm -fa "Monospace" -fs 18 \
      -e bash -c "
        cd \"$TARGET_DIR\" || exit;
        ./git
      "
