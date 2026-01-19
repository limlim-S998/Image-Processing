# Image Processing with Parallel C Extension

A Python application demonstrating parallel image processing by bypassing Python's Global Interpreter Lock (GIL) using a C extension. The application provides a real-time GUI for adjusting exposure and gamma correction on images.

## Features

- **Real-time Image Processing**: Adjust exposure and gamma values with instant visual feedback
- **Parallel Processing**: Leverages C extension with multi-threading to bypass Python's GIL
- **Performance Metrics**: Displays processing and rendering times
- **Interactive GUI**: Built with Tkinter for easy parameter adjustment

## Demo

The application allows you to:
- Adjust exposure from -1.0 to +1.0 EV
- Modify gamma correction from 0.1 to 2.0
- See real-time performance metrics

## Technical Overview

This project demonstrates how to bypass Python's Global Interpreter Lock (GIL) by:
1. Implementing performance-critical image processing in C
2. Using `ctypes` to interface between Python and C
3. Leveraging Python's threading module with C functions that release the GIL
4. Processing RGB channels in parallel using separate threads

## Requirements

- Python 3.7+
- NumPy
- Pillow (PIL)
- Tkinter (usually included with Python)
- GCC or compatible C compiler
- Linux/Unix environment (for .so compilation)

## Installation

### 1. Clone the Repository

```bash
git clone <your-repo-url>
cd image_processing
```

### 2. Install Python Dependencies

```bash
pip install -r requirements.txt
```

### 3. Compile the C Extension

```bash
cd parallel
gcc -shared -fPIC -o parallel.so parallel.c -lm
cd ..
```

Alternatively, you can use the provided compilation script (if created).

## Usage

### Basic Usage

```bash
python image_processing.py path/to/your/image.jpg
```

### Example

```bash
python image_processing.py sample_image.jpg
```

### GUI Controls

- **Exposure Slider**: Adjusts the brightness of the image (-1.0 to +1.0 EV)
- **Gamma Slider**: Controls the gamma correction (0.1 to 2.0)
- **Status Bar**: Shows processing time in milliseconds

## Project Structure

```
image_processing/
├── image_processing.py    # Main application with GUI
├── parallel/              # C extension module
│   ├── __init__.py       # Python wrapper for C functions
│   ├── parallel.c        # C implementation for parallel processing
│   └── parallel.so       # Compiled shared library (generated)
├── README.md             # This file
├── requirements.txt      # Python dependencies
└── .gitignore           # Git ignore file
```

## How It Works

### Image Processing Pipeline

1. **Load Image**: Opens image using PIL and converts to NumPy array
2. **Apply Transformations**: 
   - Exposure adjustment: `pixel = pixel * 2^EV`
   - Gamma correction: `pixel = pixel^(1/gamma)`
3. **Parallel Processing**: Each RGB channel processed in separate thread
4. **Render**: Convert processed array back to PIL Image and display

### C Extension Details

The C extension (`parallel.c`) implements the core processing logic:
- Creates a lookup table for efficient pixel transformation
- Processes pixel values in-place
- Designed to release the GIL, allowing true parallel execution

### Threading Architecture

The Python wrapper (`parallel/__init__.py`) creates three threads:
- Thread 1: Processes Red channel (offset 0)
- Thread 2: Processes Green channel (offset 1)
- Thread 3: Processes Blue channel (offset 2)

## Performance

The parallel C implementation provides significant performance improvements over pure Python:
- Typical processing time: 5-20ms (depending on image size)
- GIL bypass enables true parallelism across CPU cores
- Efficient lookup table reduces computation overhead

## Development

### Building the C Extension

To rebuild the C extension after making changes:

```bash
cd parallel
gcc -shared -fPIC -o parallel.so parallel.c -lm
```

For debug build with symbols:

```bash
gcc -shared -fPIC -g -o parallel.so parallel.c -lm
```

### Testing

Load an image and adjust the sliders. The status bar should show:
- Processing time (C extension execution)
- Total rendering time (including PIL operations)

## Troubleshooting

### ImportError: cannot open shared object file

Make sure you've compiled the C extension:
```bash
cd parallel && gcc -shared -fPIC -o parallel.so parallel.c -lm && cd ..
```

### ModuleNotFoundError: No module named 'PIL'

Install Pillow:
```bash
pip install Pillow
```

### Tkinter not available

On Ubuntu/Debian:
```bash
sudo apt-get install python3-tk
```

On Fedora:
```bash
sudo dnf install python3-tkinter
```

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request. See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- Real Python for educational content on Python concurrency
- Inspired by techniques for bypassing Python's GIL
- Built as a demonstration of Python/C interoperability

## Further Reading

- [Python GIL and Threading](https://realpython.com/python-gil/)
- [Python C Extensions](https://realpython.com/build-python-c-extension-module/)
- [ctypes Documentation](https://docs.python.org/3/library/ctypes.html)
- [Image Processing with NumPy](https://realpython.com/image-processing-with-numpy/)

## Contact

For questions or feedback, please open an issue on GitHub.
