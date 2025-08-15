# MenuBarText

A lightweight macOS app that displays customizable text in your menu bar area when it's hidden. Perfect for reminders, quotes, goals, or any text you want to keep visible while you work!

![Demo](demo.png)

## Features

✨ **Custom Text** - Display any text you want - quotes, reminders, goals, notes  
🎨 **4 Color Options** - Yellow, White, Red, Green for any background  
📍 **Adjustable Position** - Move text anywhere in the menu bar area  
🚀 **Lightweight** - Uses minimal system resources  
🔄 **Auto-start** - Launches automatically on login  
🎮 **Easy Controls** - Simple menu bar interface  

## Quick Start

### Option 1: Download Pre-built Apps
1. Download the latest release
2. Extract and run `install.sh`
3. Look for the quote bubble icon in your menu bar

### Option 2: Build from Source
```bash
git clone https://github.com/yourusername/MenuBarText.git
cd MenuBarText
chmod +x install.sh
./install.sh
```

## Usage

### Basic Controls
- **Click the quote bubble** in your menu bar for options
- **"Set Custom Text..."** - Enter any text you want to display
- **"Text Color"** - Choose from 4 color options
- **"Open Adjustment Panel"** - Fine-tune text position

### Position Adjustment
- **← Left / Right →** - Move text horizontally
- **↑ Up / Down ↓** - Move text vertically  
- **Reset Position** - Return to default location

### Auto-start Management
- **Start/Stop Quotes** - Toggle the overlay on/off
- **Quit Controller** - Stop the menu bar controller

## Requirements

- macOS 13.0 or later
- Menu bar set to auto-hide (System Preferences → Dock & Menu Bar)

## How It Works

The app consists of two components:
1. **MenuBarTextOverlay.app** - Displays the actual text
2. **MenuBarTextController.app** - Provides menu bar controls

Both apps are lightweight and use file-based communication for real-time updates.

## Customization

### Changing Text
Click the text bubble → "Set Custom Text..." → Enter your text

### Adjusting Colors  
Click the quote bubble → "Text Color" → Pick your preferred color

### Fine-tuning Position
Click the quote bubble → "Open Adjustment Panel" → Use arrow buttons

## Uninstall

```bash
# Stop auto-start
launchctl unload ~/Library/LaunchAgents/com.motivation.controller.plist

# Remove files
rm -rf /Applications/MenuBarTextOverlay.app
rm -rf /Applications/MenuBarTextController.app
rm ~/Library/LaunchAgents/com.menubartext.controller.plist
rm ~/.menubartext_content ~/.menubartext_position ~/.menubartext_color
```

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- Built with Swift and Cocoa
- Inspired by the need for persistent motivation during coding sessions
- Thanks to the macOS development community

---

**Made with ❤️ for anyone who wants persistent text reminders**