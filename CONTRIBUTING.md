# Contributing to MenuBarText

Thank you for your interest in contributing to MenuBarText! 🎉

## Getting Started

### Prerequisites

- macOS 13.0 or later
- Xcode Command Line Tools
- Basic knowledge of Swift and Cocoa

### Development Setup

1. Fork the repository
2. Clone your fork:
   ```bash
   git clone https://github.com/yourusername/MenuBarText.git
   cd MenuBarText
   ```
3. Test the installation:
   ```bash
   ./install.sh
   ```

## Project Structure

```
MenuBarText/
├── src/
│   ├── menubar_text.swift           # Main overlay app
│   └── menubar_text_controller.swift # Menu bar controller
├── install.sh                     # Installation script
├── uninstall.sh                   # Uninstallation script
├── README.md                      # Project documentation
└── LICENSE                        # MIT License
```

## How to Contribute

### Reporting Bugs

1. Check existing issues first
2. Create a detailed bug report including:
   - macOS version
   - Steps to reproduce
   - Expected vs actual behavior
   - Screenshots if applicable

### Suggesting Features

1. Open an issue with the "enhancement" label
2. Describe the feature and its benefits
3. Consider implementation complexity

### Code Contributions

#### Before You Start

- Check existing issues and PRs
- Discuss major changes in an issue first
- Follow the existing code style

#### Making Changes

1. Create a feature branch:
   ```bash
   git checkout -b feature/your-feature-name
   ```
2. Make your changes
3. Test thoroughly:
   ```bash
   ./install.sh  # Test installation
   # Test all functionality
   ./uninstall.sh  # Test cleanup
   ```
4. Commit with clear messages:
   ```bash
   git commit -m "Add: new color option for better visibility"
   ```

#### Pull Request Process

1. Update documentation if needed
2. Add your changes to CHANGELOG.md
3. Ensure all tests pass
4. Create a pull request with:
   - Clear title and description
   - Reference related issues
   - Screenshots for UI changes

## Code Style Guidelines

### Swift Code

- Use 4 spaces for indentation
- Follow Swift naming conventions
- Add comments for complex logic
- Keep functions focused and small

### File Organization

- Keep source files in `src/` directory
- Use descriptive file names
- Separate concerns appropriately

## Testing

### Manual Testing Checklist

- [ ] App installs correctly
- [ ] Menu bar icon appears
- [ ] Quote setting works
- [ ] Color changes apply
- [ ] Position adjustment works
- [ ] Auto-start functions
- [ ] Uninstall cleans up properly

### Testing on Different Configurations

- Different macOS versions
- Various screen resolutions
- Multiple monitor setups
- Different menu bar configurations

## Documentation

### README Updates

- Keep installation instructions current
- Update feature lists
- Maintain screenshot accuracy

### Code Documentation

- Comment complex algorithms
- Document public interfaces
- Explain non-obvious decisions

## Community Guidelines

### Be Respectful

- Use inclusive language
- Be constructive in feedback
- Help newcomers

### Communication

- Use GitHub issues for bugs/features
- Be clear and concise
- Provide context and examples

## Recognition

Contributors will be acknowledged in:

- README.md contributors section
- Release notes
- Special thanks for significant contributions

## Questions?

Feel free to:

- Open an issue for questions
- Start a discussion for ideas
- Reach out to maintainers

Thank you for making MenuBarText better! 🚀
