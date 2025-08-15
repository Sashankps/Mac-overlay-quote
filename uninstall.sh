#!/bin/bash

echo "🗑️  Uninstalling MenuBarText..."
echo ""

# Stop and remove launch agent
echo "⏹️  Stopping auto-start service..."
launchctl unload ~/Library/LaunchAgents/com.menubartext.controller.plist 2>/dev/null
rm -f ~/Library/LaunchAgents/com.menubartext.controller.plist

# Kill running processes
echo "🛑 Stopping running applications..."
pkill -f MenuBarTextController 2>/dev/null
pkill -f MenuBarTextOverlay 2>/dev/null

# Remove applications
echo "📱 Removing applications..."
rm -rf /Applications/MenuBarTextOverlay.app
rm -rf /Applications/MenuBarTextController.app

# Remove user settings (optional)
read -p "🗂️  Remove saved quotes and settings? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    rm -f ~/.menubartext_content
    rm -f ~/.menubartext_position  
    rm -f ~/.menubartext_color
    echo "✅ Settings removed"
else
    echo "📝 Settings preserved"
fi

echo ""
echo "✅ MenuBarText has been uninstalled"
echo "Thanks for using MenuBarText! 👋"