#!/bin/bash
# Ordena los archivos de una carpeta en subcarpetas por extensión
carpeta="${1:-.}"
for archivo in "$carpeta"/*; do
  [ -f "$archivo" ] || continue
  nombre=$(basename "$archivo")
  ext="${nombre##*.}"
  [ "$ext" = "$nombre" ] && ext="sin_extension"
  mkdir -p "$carpeta/$ext"
  mv "$archivo" "$carpeta/$ext/"
done
echo "Listo: $carpeta ordenada"
