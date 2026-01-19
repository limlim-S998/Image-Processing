# Contributing to Image Processing

Thank you for considering contributing to this project! This document provides guidelines and instructions for contributing.

## Getting Started

1. Fork the repository
2. Clone your fork: `git clone <your-fork-url>`
3. Create a new branch: `git checkout -b feature/your-feature-name`
4. Make your changes
5. Test your changes
6. Commit your changes: `git commit -am 'Add some feature'`
7. Push to the branch: `git push origin feature/your-feature-name`
8. Submit a pull request

## Development Setup

### Prerequisites

- Python 3.7 or higher
- GCC compiler
- Git

### Setting Up Your Environment

```bash
# Clone the repository
git clone <repo-url>
cd image_processing

# Create a virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Compile the C extension
cd parallel
gcc -shared -fPIC -o parallel.so parallel.c -lm
cd ..
```

## Code Style

### Python Code

- Follow PEP 8 guidelines
- Use type hints where appropriate
- Write docstrings for functions and classes
- Keep functions focused and concise

### C Code

- Follow standard C coding conventions
- Comment complex logic
- Use meaningful variable names
- Ensure memory safety

## Testing

Before submitting a pull request:

1. **Test the application**: Run the program with various images
2. **Check performance**: Ensure no performance regressions
3. **Verify compilation**: Ensure C extension compiles without warnings

```bash
# Test with a sample image
python image_processing.py test_image.jpg
```

## Types of Contributions

### Bug Fixes

- Clearly describe the bug in your PR
- Include steps to reproduce
- Explain how your fix addresses the issue

### New Features

- Discuss major features in an issue first
- Keep features focused and well-documented
- Update README.md with new functionality

### Performance Improvements

- Include benchmarks showing improvement
- Explain the optimization technique used
- Ensure accuracy is maintained

### Documentation

- Fix typos and unclear explanations
- Add examples and tutorials
- Improve code comments

## Pull Request Process

1. **Update Documentation**: Update README.md if needed
2. **Test Thoroughly**: Ensure all functionality works
3. **Write Clear Commit Messages**: Use descriptive commit messages
4. **Reference Issues**: Link to relevant issues in your PR
5. **Be Responsive**: Address review comments promptly

## Commit Message Guidelines

Use clear and descriptive commit messages:

```
Add feature: Brief description

More detailed explanation if needed.
Fixes #123
```

Examples:
- `Fix: Memory leak in parallel processing`
- `Add: Support for additional image formats`
- `Docs: Update installation instructions`
- `Perf: Optimize lookup table generation`

## Reporting Bugs

When reporting bugs, include:

1. **Python version**: Output of `python --version`
2. **Operating system**: Linux, macOS, Windows
3. **Steps to reproduce**: Exact steps to trigger the bug
4. **Expected behavior**: What should happen
5. **Actual behavior**: What actually happens
6. **Error messages**: Full error traceback if applicable

## Suggesting Enhancements

When suggesting enhancements:

1. **Use a clear title**: Describe the enhancement
2. **Provide rationale**: Explain why it's useful
3. **Describe behavior**: How should it work?
4. **Consider alternatives**: What other approaches were considered?

## Code of Conduct

- Be respectful and inclusive
- Welcome newcomers
- Focus on constructive feedback
- Respect differing opinions

## Questions?

Feel free to open an issue with your question. We're here to help!

## License

By contributing, you agree that your contributions will be licensed under the MIT License.
