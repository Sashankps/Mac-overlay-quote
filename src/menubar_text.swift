#!/usr/bin/env swift

import Cocoa

class MenuBarTextApp: NSObject, NSApplicationDelegate {
    var window: NSWindow!
    var label: NSTextField!
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        guard let screen = NSScreen.main else { return }
        let menuBarHeight = NSStatusBar.system.thickness
        
        window = NSWindow(
            contentRect: NSRect(x: 0, y: screen.frame.height - menuBarHeight, width: screen.frame.width, height: menuBarHeight),
            styleMask: [.borderless], backing: .buffered, defer: false
        )
        
        window.isOpaque = false
        window.backgroundColor = .clear
        window.level = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.maximumWindow)))
        window.ignoresMouseEvents = true
        window.collectionBehavior = [.canJoinAllSpaces, .stationary]
        
        // Load custom text from file or use default
        let customText = loadCustomText()
        let position = loadPosition()
        let color = loadColor()
        
        label = NSTextField(labelWithString: customText)
        label.textColor = color
        label.backgroundColor = .clear
        label.font = NSFont.systemFont(ofSize: 14, weight: .semibold)
        label.alignment = .left
        label.frame = NSRect(x: CGFloat(position.x), y: CGFloat(position.y), width: window.contentView!.bounds.width - CGFloat(position.x), height: 20)
        label.autoresizingMask = [.width, .height]
        
        window.contentView?.addSubview(label)
        window.makeKeyAndOrderFront(nil)
        
        // Watch for quote and position file changes
        startWatchingFiles()
    }
    
    func loadCustomText() -> String {
        let textFilePath = NSHomeDirectory() + "/.menubartext_content"
        if let text = try? String(contentsOfFile: textFilePath, encoding: .utf8).trimmingCharacters(in: .whitespacesAndNewlines),
           !text.isEmpty {
            return text
        }
        return "Your custom text here"
    }
    
    func loadPosition() -> (x: Int, y: Int) {
        let posFilePath = NSHomeDirectory() + "/.menubartext_position"
        if let posData = try? String(contentsOfFile: posFilePath, encoding: .utf8),
           let data = posData.data(using: .utf8),
           let json = try? JSONSerialization.jsonObject(with: data) as? [String: Int],
           let x = json["x"], let y = json["y"] {
            return (x, y)
        }
        return (20, 5) // Default position
    }
    
    func loadColor() -> NSColor {
        let colorFilePath = NSHomeDirectory() + "/.menubartext_color"
        if let colorName = try? String(contentsOfFile: colorFilePath, encoding: .utf8).trimmingCharacters(in: .whitespacesAndNewlines) {
            switch colorName {
            case "yellow": return .systemYellow
            case "white": return .white
            case "red": return .systemRed
            case "green": return .systemGreen
            default: return .systemYellow
            }
        }
        return .systemYellow // Default color
    }
    
    func startWatchingFiles() {
        // Check for file changes every 1 second
        Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            // Check text changes
            let newText = self.loadCustomText()
            if self.label.stringValue != newText {
                self.label.stringValue = newText
            }
            
            // Check position changes
            let newPosition = self.loadPosition()
            let currentFrame = self.label.frame
            if Int(currentFrame.origin.x) != newPosition.x || Int(currentFrame.origin.y) != newPosition.y {
                self.label.frame = NSRect(
                    x: CGFloat(newPosition.x), 
                    y: CGFloat(newPosition.y), 
                    width: self.window.contentView!.bounds.width - CGFloat(newPosition.x), 
                    height: 20
                )
            }
            
            // Check color changes
            let newColor = self.loadColor()
            if self.label.textColor != newColor {
                self.label.textColor = newColor
            }
        }
    }
}

let app = NSApplication.shared
let delegate = MenuBarTextApp()
app.delegate = delegate
app.run()