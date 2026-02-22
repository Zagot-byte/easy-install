# Easy Install

A convenient shell script for quickly installing multiple software packages and dependencies on Linux systems.

## Overview

**easy-install** is a bash-based installation tool that provides organized, category-based installation profiles for various software packages. Instead of manually installing applications one by one, this project allows you to run a single command to install an entire software stack tailored to your needs.

## Features

- 🚀 **Quick Setup** - Install multiple packages with a single command
- 📦 **Category-Based Organization** - Pre-configured installation profiles for different use cases
- 🛠️ **Modular Design** - Each category can be installed independently
- 💾 **Dependency Management** - Handles package dependencies automatically
- 🎮 **Multiple Profiles** - Support for various development, gaming, and system configurations

## Installation Categories

The repository includes pre-configured installation profiles for:

- **Core** (`core.txt`) - Essential system packages and utilities
- **Development** (`dev.txt`) - Programming tools and development environments
- **Cybersecurity** (`cyber.txt`) - Security tools and penetration testing utilities
- **Applications** (`apps.txt`) - Common applications and software
- **Gaming** (`gaming.txt`) - Gaming-related packages and utilities
- **Gaming Runtime** (`game-run.sh`) - Game execution and runtime configuration
- **GPU Stack** (`gpu-stack.txt`) - GPU drivers and CUDA development tools
- **Virtual Machines** (`virtualmachines.txt`) - Virtualization software and hypervisors
- **Networking** (`net.txt`) - Network utilities and tools

## Usage

### Basic Installation

```bash
chmod +x install.sh
./install.sh
