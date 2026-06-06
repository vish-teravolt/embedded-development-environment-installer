#!/bin/bash

###############################################################################

# Embedded Development Environment Installer

#

# Author      : Vishal Kumar Sahni

# Designation : Senior R&D Embedded Engineer

# Company     : Teravolt Labs

#

# Version     : 4.0

###############################################################################

set -e

WORKSPACE="$HOME/embedded"
VENV_DIR="$HOME/.embedded_env"

###############################################################################

# FUNCTIONS

###############################################################################

check_install() {

local PACKAGE="$1"

echo ""
echo "====================================================="
echo "Checking Package : $PACKAGE"
echo "====================================================="

if dpkg -s "$PACKAGE" >/dev/null 2>&1; then

    echo "[FOUND] $PACKAGE already installed"

else

    echo "[MISSING] $PACKAGE not installed"

    read -p "Install $PACKAGE ? (y/N): " ANSWER

    if [[ "$ANSWER" =~ ^[Yy]$ ]]; then

        sudo apt install -y "$PACKAGE"

    else

        echo "Skipped $PACKAGE"

    fi

fi

}

###############################################################################

# BANNER

###############################################################################

echo "====================================================="
echo " Embedded Development Environment Installer"
echo "====================================================="
echo " Author      : Vishal Kumar Sahni"
echo " Designation : Senior R&D Embedded Engineer"
echo " Company     : Teravolt Labs"
echo "====================================================="

###############################################################################

# UPDATE

###############################################################################

sudo apt update

###############################################################################

# CORE PACKAGES

###############################################################################

check_install git
check_install curl
check_install wget
check_install build-essential
check_install cmake
check_install ninja-build
check_install python3
check_install python3-pip
check_install python3-venv
check_install python3-dev
check_install clang
check_install gdb
check_install unzip
check_install zip
check_install tree
check_install htop
check_install screen
check_install minicom
check_install picocom
check_install usbutils
check_install net-tools

###############################################################################

# EMBEDDED TOOLCHAIN

###############################################################################

check_install gcc-arm-none-eabi
check_install binutils-arm-none-eabi
check_install libnewlib-arm-none-eabi
check_install openocd
check_install stlink-tools
check_install dfu-util

###############################################################################

# NETWORK TOOLS

###############################################################################

check_install wireshark
check_install nmap
check_install tcpdump
check_install mosquitto
check_install mosquitto-clients

###############################################################################

# SNAP

###############################################################################

check_install snapd

###############################################################################

# PYTHON ENVIRONMENT

###############################################################################

echo ""
echo "====================================================="
echo "Python Embedded Environment"
echo "====================================================="

if [ -d "$VENV_DIR" ]; then


echo "[FOUND] Virtual Environment Exists"

else

echo "[CREATE] Creating Virtual Environment"

python3 -m venv "$VENV_DIR"

source "$VENV_DIR/bin/activate"

pip install --upgrade pip setuptools wheel

deactivate

fi

###############################################################################

# PLATFORMIO

###############################################################################

echo ""
echo "====================================================="
echo "Checking PlatformIO"
echo "====================================================="

source "$VENV_DIR/bin/activate"

if pip show platformio >/dev/null 2>&1; then

echo "[FOUND] PlatformIO already installed"

else

read -p "Install PlatformIO? (y/N): " ANSWER

if [[ "$ANSWER" =~ ^[Yy]$ ]]; then

    pip install \
    platformio \
    esptool \
    pyserial \
    black \
    flake8 \
    pytest \
    jupyter

fi

fi

deactivate

###############################################################################

# VS CODE

###############################################################################

echo ""
echo "====================================================="
echo "Checking VS Code"
echo "====================================================="

if snap list 2>/dev/null | grep -q "^code "; then

echo "[FOUND] VS Code already installed"

else

read -p "Install VS Code? (y/N): " ANSWER

if [[ "$ANSWER" =~ ^[Yy]$ ]]; then

    sudo snap install code --classic

fi

fi

###############################################################################

# WORKSPACE

###############################################################################

mkdir -p "$WORKSPACE"

###############################################################################

# RASPBERRY PI PICO SDK

###############################################################################

echo ""
echo "====================================================="
echo "Checking Raspberry Pi Pico SDK"
echo "====================================================="

if [ -d "$WORKSPACE/pico-sdk" ]; then


echo "[FOUND] Pico SDK already exists"


else


read -p "Install Pico SDK? (y/N): " ANSWER

if [[ "$ANSWER" =~ ^[Yy]$ ]]; then

    git clone https://github.com/raspberrypi/pico-sdk.git \
    "$WORKSPACE/pico-sdk"

fi


fi

###############################################################################

# ESP-IDF

###############################################################################

echo ""
echo "====================================================="
echo "Checking ESP-IDF"
echo "====================================================="

if [ -d "$WORKSPACE/esp-idf" ]; then


echo "[FOUND] ESP-IDF already exists"


else

read -p "Install ESP-IDF? (y/N): " ANSWER

if [[ "$ANSWER" =~ ^[Yy]$ ]]; then

    git clone --recursive \
    https://github.com/espressif/esp-idf.git \
    "$WORKSPACE/esp-idf"

fi


fi

###############################################################################

# BASH ALIAS

###############################################################################

if ! grep -q "embedded_env" "$HOME/.bashrc"; then


echo "" >> "$HOME/.bashrc"
echo "# Embedded Python Environment" >> "$HOME/.bashrc"
echo "alias embedded_env='source $HOME/.embedded_env/bin/activate'" >> "$HOME/.bashrc"


fi

###############################################################################

# SERIAL PERMISSIONS

###############################################################################

sudo usermod -aG dialout "$USER" || true

###############################################################################

# SUMMARY

###############################################################################

echo ""
echo "====================================================="
echo "Installation Complete"
echo "====================================================="
echo "Workspace : $WORKSPACE"
echo "Python Env: $VENV_DIR"
echo "Author    : Vishal Kumar Sahni"
echo "Company   : Teravolt Labs"
echo "====================================================="
echo ""
echo "To activate Python environment:"
echo ""
echo "embedded_env"
echo ""
echo "Logout/Login recommended."

