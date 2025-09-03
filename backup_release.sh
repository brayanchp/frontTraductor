#!/bin/bash

# Obtener fecha y hora en formato YYYYMMDD_HHMMSS
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BRANCH="backup-release/$TIMESTAMP"

# Cambiar a main

# Crear y cambiar a nueva rama
git checkout -b "$BRANCH"

# Subir la nueva rama al remoto
git push origin "$BRANCH"

# Volver a main
git checkout master

echo "✅ Rama $BRANCH creada, pusheada y regresaste a master"


sleep 30