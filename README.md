# Embedded Development Environment Installer

Automated Embedded Development Environment Setup Script for Ubuntu and Zorin OS.

## Author

**Vishal Kumar Sahni**
Senior R&D Embedded Engineer
Teravolt Labs

---

## Overview

This script automates the installation and configuration of a complete Embedded Development Environment.

The installer checks whether a package is already installed before attempting installation.

The script supports:

* Embedded Linux Development
* STM32 Development
* ESP32 Development
* Raspberry Pi Pico Development
* ARM Toolchain Setup
* PlatformIO Setup
* VS Code Installation
* OpenOCD
* ST-Link
* Serial Communication Tools
* Python Virtual Environment

---

## Features

### Package Verification

Before installing a package, the script:

1. Checks if the package is already installed.
2. Prompts the user for confirmation.
3. Installs only when requested.
4. Skips already installed packages.

---

### Core Development Tools

Installs:

* Git
* Curl
* Wget
* Build Essential
* CMake
* Ninja Build
* Python3
* Python3 Pip
* Python3 Venv
* Python3 Development Headers
* GDB
* Clang
* Tree
* Htop

---

### Embedded Development Tools

Installs:

* ARM GCC Toolchain
* Binutils ARM
* Newlib
* OpenOCD
* ST-Link Tools
* DFU Utility

---

### Communication Tools

Installs:

* Minicom
* Picocom
* Screen
* USB Utilities

---

### Network Analysis Tools

Installs:

* Wireshark
* Nmap
* TCPDump
* Mosquitto MQTT Broker
* Mosquitto MQTT Client

---

### Python Embedded Environment

Creates a dedicated Python Virtual Environment:

```text
~/.embedded_env
```

This environment is used to install:

* PlatformIO
* ESPTool
* PySerial
* Black
* Flake8
* PyTest
* Jupyter

````

---

## VS Code

The script can install Visual Studio Code using Snap.

```bash
sudo snap install code --classic
````

---

## Raspberry Pi Pico SDK

Workspace Location:

```text
~/embedded/pico-sdk
```

Repository:

```text
https://github.com/raspberrypi/pico-sdk
```

---

## ESP-IDF

Workspace Location:

```text
~/embedded/esp-idf
```

Repository:

```text
https://github.com/espressif/esp-idf
```

---

## Workspace

The installer automatically creates:

```text
~/embedded
```

Directory Structure:

```text
embedded/
├── pico-sdk
└── esp-idf
```

---

## Installation

Make script executable:

```bash
chmod +x embedded_setup.sh
```

Run installer:

```bash
./embedded_setup.sh
```

---

## Python Environment

Activate manually:

```bash
source ~/.embedded_env/bin/activate
```

Deactivate:

```bash
deactivate
```

---

## Alias Support

The installer automatically adds the following alias:

```bash
embedded_env
```

Usage:

```bash
embedded_env
```

---

## Verify Installation

Check PlatformIO:

```bash
platformio --version
```

Check ARM GCC:

```bash
arm-none-eabi-gcc --version
```

Check OpenOCD:

```bash
openocd --version
```

Check Git:

```bash
git --version
```

---

## Serial Permissions

The installer automatically adds the current user to the Dialout group.

Log out and log back in after installation.

```bash
sudo usermod -aG dialout $USER
```

---

## Supported Operating Systems

* Ubuntu 22.04+
* Ubuntu 24.04+
* Zorin OS 17+

---

## Version

Current Version:

```text
4.0
```

---

## License

MIT License

---

## Maintainer

Vishal Kumar Sahni
Senior R&D Embedded Engineer
Teravolt Labs
