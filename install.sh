#!/bin/bash

echo "🚀 Installing MenuBarText..."
echo ""

# Check macOS version
if [[ $(sw_vers -productVersion | cut -d. -f1) -lt 13 ]]; then
    echo "❌ Error: macOS 13.0 or later required"
    exit 1
fi

# Create app bundles
echo "📦 Building applications..."

# Build MenuBarTextOverlay.app
mkdir -p MenuBarTextOverlay.app/Contents/MacOS
mkdir -p MenuBarTextOverlay.app/Contents/Resources

swiftc -o MenuBarTextOverlay.app/Contents/MacOS/MenuBarTextOverlay src/menubar_text.swift -framework Cocoa

cat > MenuBarTextOverlay.app/Contents/Info.plist << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>CFBundleExecutable</key>
	<string>MenuBarTextOverlay</string>
	<key>CFBundleIdentifier</key>
	<string>com.menubartext.overlay</string>
	<key>CFBundleName</key>
	<string>MenuBarTextOverlay</string>
	<key>CFBundleVersion</key>
	<string>1.0</string>
	<key>CFBundleShortVersionString</key>
	<string>1.0</string>
	<key>LSUIElement</key>
	<true/>
	<key>LSMinimumSystemVersion</key>
	<string>13.0</string>
</dict>
</plist>
EOF

# Build MenuBarTextController.app
mkdir -p MenuBarTextController.app/Contents/MacOS
mkdir -p MenuBarTextController.app/Contents/Resources

swiftc -o MenuBarTextController.app/Contents/MacOS/MenuBarTextController src/menubar_text_controller.swift -framework Cocoa

cat > MenuBarTextController.app/Contents/Info.plist << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>CFBundleExecutable</key>
	<string>MenuBarTextController</string>
	<key>CFBundleIdentifier</key>
	<string>com.menubartext.controller</string>
	<key>CFBundleName</key>
	<string>MenuBarTextController</string>
	<key>CFBundleVersion</key>
	<string>1.0</string>
	<key>CFBundleShortVersionString</key>
	<string>1.0</string>
	<key>LSUIElement</key>
	<true/>
	<key>LSMinimumSystemVersion</key>
	<string>13.0</string>
</dict>
</plist>
EOF

# Install to Applications
echo "📱 Installing to Applications folder..."
cp -r MenuBarTextOverlay.app /Applications/
cp -r MenuBarTextController.app /Applications/

# Set up auto-start
echo "⚙️  Setting up auto-start..."
CONTROLLER_PATH="/Applications/MenuBarTextController.app"
CONTROLLER_PLIST="$HOME/Library/LaunchAgents/com.menubartext.controller.plist"

cat > "$CONTROLLER_PLIST" << EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.menubartext.controller</string>
    <key>ProgramArguments</key>
    <array>
        <string>$CONTROLLER_PATH/Contents/MacOS/MenuBarTextController</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
    <key>ProcessType</key>
    <string>Interactive</string>
</dict>
</plist>
EOF

# Load the launch agent
launchctl unload "$CONTROLLER_PLIST" 2>/dev/null
launchctl load "$CONTROLLER_PLIST"

# Clean up build artifacts
rm -rf MenuBarTextOverlay.app MenuBarTextController.app

echo ""
echo "✅ Installation complete!"
echo ""
echo "🎯 Next steps:"
echo "1. Make sure your menu bar is set to auto-hide:"
echo "   System Preferences → Dock & Menu Bar → Automatically hide and show the menu bar"
echo ""
echo "2. Look for the quote bubble icon in your menu bar"
echo "3. Click it to set your custom quote and adjust settings"
echo ""
echo "🎉 Enjoy your custom menu bar text!"