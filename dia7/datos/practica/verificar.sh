#!/usr/bin/env bash
# Uso: ./verificar.sh CARPETA
# Completa las líneas marcadas con ____

CARPETA="$1"

if [ ! -f "$CARPETA/SHA256SUMS" ]; then
    echo "No encuentro SHA256SUMS en: $CARPETA"
    exit 2
fi

cd "$CARPETA" || exit 2

if sha256sum ____ --quiet SHA256SUMS; then
    echo "____"
    exit ____
else
    echo "____"
    exit ____
fi
