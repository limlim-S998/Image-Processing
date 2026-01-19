# Installation Guide

This guide provides detailed installation instructions for different operating systems.

## Table of Contents

- [Linux](#linux)
- [macOS](#macos)
- [Windows](#windows)
- [Docker](#docker)
- [Troubleshooting](#troubleshooting)

## Linux

### Ubuntu/Debian

```bash
# Install system dependencies
sudo apt-get update
sudo apt-get install python3 python3-pip python3-dev python3-tk gcc build-essential

# Clone the repository
git clone <your-repo-url>
cd image_processing

# Create virtual environment (recommended)
python3 -m venv venv
source venv/bin/activate

# Install Python dependencies
pip install -r requirements.txt

# Compile C extension
cd parallel
gcc -shared -fPIC -o parallel.so parallel.c -lm
cd ..

# Run the application
python image_processing.py path/to/image.jpg
```

### Fedora/RHEL/CentOS

```bash
# Install system dependencies
sudo dnf install python3 python3-pip python3-devel python3-tkinter gcc

# Follow the same steps as Ubuntu above
```

### Arch Linux

```bash
# Install system dependencies
sudo pacman -S python python-pip tk gcc

# Follow the same steps as Ubuntu above
```

## macOS

### Using Homebrew

```bash
# Install Homebrew if not already installed
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Install Python and dependencies
brew install python gcc

# Clone the repository
git clone <your-repo-url>
cd image_processing

# Create virtual environment
python3 -m venv venv
source venv/bin/activate

# Install Python dependencies
pip install -r requirements.txt

# Compile C extension
cd parallel
gcc -shared -fPIC -o parallel.so parallel.c -lm
cd ..

# Run the application
python image_processing.py path/to/image.jpg
```

### Note on Tkinter

Tkinter should be included with Python on macOS. If you encounter issues:

```bash
brew install python-tk
```

## Windows

### Using WSL (Recommended)

The easiest way to run this on Windows is through Windows Subsystem for Linux (WSL):

1. Install WSL2: [Microsoft's WSL Installation Guide](https://docs.microsoft.com/en-us/windows/wsl/install)
2. Install Ubuntu from Microsoft Store
3. Follow the Linux installation instructions above

### Native Windows (Advanced)

Compiling C extensions on Windows is more complex. You'll need:

1. **Install Python**: Download from [python.org](https://www.python.org/downloads/)
2. **Install Visual Studio Build Tools**: Download from [Microsoft](https://visualstudio.microsoft.com/downloads/)
3. **Install dependencies**:
   ```cmd
   pip install -r requirements.txt
   ```
4. **Compile C extension**:
   ```cmd
   cd parallel
   cl /LD parallel.c /Fe:parallel.dll
   ```
   Note: You may need to modify the `__init__.py` to load `.dll` instead of `.so`

## Docker

For a containerized environment:

```bash
# Create a Dockerfile (example provided below)
docker build -t image-processing .

# Run with X11 forwarding for GUI
xhost +local:docker
docker run -it --rm \
  -e DISPLAY=$DISPLAY \
  -v /tmp/.X11-unix:/tmp/.X11-unix \
  -v $(pwd)/images:/images \
  image-processing /images/sample.jpg
```

### Sample Dockerfile

```dockerfile
FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    python3-tk \
    gcc \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements.txt .
RUN pip3 install -r requirements.txt

COPY . .
RUN cd parallel && gcc -shared -fPIC -o parallel.so parallel.c -lm

ENTRYPOINT ["python3", "image_processing.py"]
```

## Verifying Installation

After installation, verify everything works:

```bash
# Check Python version
python --version  # Should be 3.7+

# Check if dependencies are installed
python -c "import numpy; import PIL; print('Dependencies OK')"

# Check if C extension is compiled
ls -l parallel/parallel.so  # Should exist

# Run with a test image
python image_processing.py test_image.jpg
```

## Troubleshooting

### C Extension Won't Compile

**Error**: `gcc: command not found`
```bash
# Ubuntu/Debian
sudo apt-get install gcc build-essential

# macOS
xcode-select --install

# Fedora
sudo dnf install gcc
```

**Error**: `fatal error: math.h: No such file or directory`
```bash
# Install development headers
sudo apt-get install build-essential
```

### Tkinter Issues

**Error**: `ModuleNotFoundError: No module named '_tkinter'`
```bash
# Ubuntu/Debian
sudo apt-get install python3-tk

# Fedora
sudo dnf install python3-tkinter

# macOS
brew install python-tk
```

### Import Errors

**Error**: `ImportError: cannot open shared object file`

Make sure you're running from the correct directory:
```bash
cd image_processing
python image_processing.py image.jpg
```

### Permission Issues

If you get permission errors:
```bash
# Make sure the .so file is readable
chmod 644 parallel/parallel.so
```

### Display Issues on Linux

If GUI doesn't appear:
```bash
# Check DISPLAY variable
echo $DISPLAY

# If empty, set it
export DISPLAY=:0
```

## Development Installation

For development, install additional tools:

```bash
# Install development dependencies
pip install pytest black flake8 mypy

# Install in editable mode
pip install -e .
```

## Updating

To update to the latest version:

```bash
git pull origin main
pip install -r requirements.txt --upgrade
cd parallel && gcc -shared -fPIC -o parallel.so parallel.c -lm && cd ..
```

## Uninstalling

To remove the application:

```bash
# If using virtual environment
deactivate
rm -rf venv

# Remove the directory
cd ..
rm -rf image_processing
```

## Getting Help

If you encounter issues not covered here:

1. Check existing [GitHub Issues](../../issues)
2. Open a new issue with:
   - Your OS and version
   - Python version (`python --version`)
   - Full error message
   - Steps you've tried

---

For questions, see [CONTRIBUTING.md](CONTRIBUTING.md) or open an issue.
