#!/usr/bin/env bash

### ===============================
###   CONSTANTS
### ===============================

CAMUNDA_URL="https://downloads.camunda.cloud/release/camunda-modeler/5.41.0/camunda-modeler-5.41.0-linux-x64.tar.gz"
CAMUNDA_TARBALL="camunda-modeler-5.41.0-linux-x64.tar.gz"
CAMUNDA_INSTALL_DIR="$HOME/.local/share/CamundaModeler"

DESKTOP_URL="https://raw.githubusercontent.com/Diogo1457/Camunda-Modeler-GNOME-Integration/refs/heads/main/camunda.desktop"
DESKTOP_FILE="$HOME/.local/share/applications/camunda.desktop"

USER_NAME="$(whoami)"

### ===============================
###   DOWNLOAD CAMUNDA MODELER
### ===============================

echo "[INFO] Downloading Camunda Modeler..."
wget -O "$CAMUNDA_TARBALL" "$CAMUNDA_URL"

echo "[INFO] Extracting..."
mkdir -p "$CAMUNDA_INSTALL_DIR"
tar -xvzf "$CAMUNDA_TARBALL" -C "$CAMUNDA_INSTALL_DIR" --strip-components=1

### ===============================
###   CLEAN UP
### ===============================

echo "[INFO] Removing downloaded archive..."
rm -f "$CAMUNDA_TARBALL"

### ===============================
###   DOWNLOAD DESKTOP FILE
### ===============================

echo "[INFO] Downloading GNOME desktop file..."
wget -O "$DESKTOP_FILE" "$DESKTOP_URL"

### ===============================
###   FIX USERNAME IN DESKTOP FILE
### ===============================

echo "[INFO] Replacing \$USER with actual username..."
sed -i "s|\$USER|$USER_NAME|g" "$DESKTOP_FILE"

### ===============================
###   FIX PERMISSIONS
### ===============================

chmod +x "$DESKTOP_FILE"

### ===============================
###   DONE
### ===============================

echo "[SUCCESS] Camunda Modeler GNOME integration installed!"
echo "You should now see 'Camunda Modeler' in your GNOME app launcher."
