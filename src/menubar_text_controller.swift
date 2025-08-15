#!/usr/bin/env swift

import Cocoa

class MenuBarTextController: NSObject, NSApplicationDelegate {
    var statusItem: NSStatusItem!
    var isTextOverlayRunning = false
    var adjustmentWindow: NSWindow?
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        
        if let button = statusItem.button {
            button.image = NSImage(systemSymbolName: "quote.bubble", accessibilityDescription: "Motivation")
            button.image?.size = NSSize(width: 16, height: 16)
        }
        
        let menu = NSMenu()
        
        menu.addItem(NSMenuItem(title: "Start Text", action: #selector(startTextOverlay), keyEquivalent: "s"))
        menu.addItem(NSMenuItem(title: "Stop Text", action: #selector(stopTextOverlay), keyEquivalent: "x"))
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "Set Custom Text...", action: #selector(setCustomText), keyEquivalent: "c"))
        menu.addItem(NSMenuItem.separator())
        
        // Color submenu
        let colorMenu = NSMenu()
        colorMenu.addItem(NSMenuItem(title: "🟡 Yellow", action: #selector(setYellowColor), keyEquivalent: ""))
        colorMenu.addItem(NSMenuItem(title: "⚪ White", action: #selector(setWhiteColor), keyEquivalent: ""))
        colorMenu.addItem(NSMenuItem(title: "🔴 Red", action: #selector(setRedColor), keyEquivalent: ""))
        colorMenu.addItem(NSMenuItem(title: "🟢 Green", action: #selector(setGreenColor), keyEquivalent: ""))
        
        let colorMenuItem = NSMenuItem(title: "Text Color", action: nil, keyEquivalent: "")
        colorMenuItem.submenu = colorMenu
        menu.addItem(colorMenuItem)
        
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "Open Adjustment Panel", action: #selector(openAdjustmentPanel), keyEquivalent: "a"))
        
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "Quit Controller", action: #selector(quit), keyEquivalent: "q"))
        
        statusItem.menu = menu
        
        // Check if text overlay is already running
        checkTextOverlayStatus()
    }
    
    @objc func startTextOverlay() {
        // Try multiple paths to find the app
        let possiblePaths = [
            "/Applications/MenuBarTextOverlay.app",
            "\(NSHomeDirectory())/Desktop/Code/MenuBarText/MenuBarTextOverlay.app",
            "\(FileManager.default.currentDirectoryPath)/MenuBarTextOverlay.app"
        ]
        
        var appPath: String?
        for path in possiblePaths {
            if FileManager.default.fileExists(atPath: path) {
                appPath = path
                break
            }
        }
        
        guard let validPath = appPath else {
            print("Could not find MenuBarTextOverlay.app")
            return
        }
        
        let task = Process()
        task.launchPath = "/usr/bin/open"
        task.arguments = [validPath]
        task.launch()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.checkTextOverlayStatus()
        }
    }
    
    @objc func stopTextOverlay() {
        let task = Process()
        task.launchPath = "/usr/bin/pkill"
        task.arguments = ["-f", "MenuBarTextOverlay"]
        task.launch()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.checkTextOverlayStatus()
        }
    }
    
    @objc func setCustomText() {
        let alert = NSAlert()
        alert.messageText = "Set Custom Text"
        alert.informativeText = "Enter your text:"
        alert.addButton(withTitle: "Set Text")
        alert.addButton(withTitle: "Cancel")
        
        let inputTextField = NSTextField(frame: NSRect(x: 0, y: 0, width: 300, height: 24))
        inputTextField.placeholderString = "Enter your text here..."
        
        // Load existing text if available
        let textFilePath = NSHomeDirectory() + "/.menubartext_content"
        if let existingText = try? String(contentsOfFile: textFilePath, encoding: .utf8).trimmingCharacters(in: .whitespacesAndNewlines),
           !existingText.isEmpty {
            inputTextField.stringValue = existingText
        }
        
        alert.accessoryView = inputTextField
        alert.window.initialFirstResponder = inputTextField
        
        let response = alert.runModal()
        if response == .alertFirstButtonReturn {
            let customText = inputTextField.stringValue.trimmingCharacters(in: .whitespacesAndNewlines)
            if !customText.isEmpty {
                // Save the custom text to file
                let textFilePath = NSHomeDirectory() + "/.menubartext_content"
                try? customText.write(toFile: textFilePath, atomically: true, encoding: .utf8)
                
                // Update the text overlay app with new text
                updateTextOverlayWithCustomText(customText)
                
                // Show confirmation
                let confirmAlert = NSAlert()
                confirmAlert.messageText = "Text Updated!"
                confirmAlert.informativeText = "Your custom text has been set: \"\(customText)\""
                confirmAlert.addButton(withTitle: "OK")
                confirmAlert.runModal()
            }
        }
    }
    
    func updateTextOverlayWithCustomText(_ text: String) {
        // Stop current text overlay if running
        if isTextOverlayRunning {
            stopTextOverlay()
            
            // Wait a bit then restart with new text
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                self.startTextOverlay()
            }
        }
    }
    
    @objc func openAdjustmentPanel() {
        if adjustmentWindow != nil {
            adjustmentWindow?.makeKeyAndOrderFront(nil)
            return
        }
        
        // Create adjustment window (smaller now)
        adjustmentWindow = NSWindow(
            contentRect: NSRect(x: 100, y: 100, width: 300, height: 120),
            styleMask: [.titled, .closable, .miniaturizable],
            backing: .buffered,
            defer: false
        )
        
        adjustmentWindow?.title = "Position Adjustment"
        adjustmentWindow?.isReleasedWhenClosed = false
        
        let contentView = NSView(frame: NSRect(x: 0, y: 0, width: 300, height: 120))
        
        // Position controls
        let positionLabel = NSTextField(labelWithString: "Position Controls:")
        positionLabel.frame = NSRect(x: 20, y: 90, width: 260, height: 20)
        positionLabel.font = NSFont.boldSystemFont(ofSize: 13)
        contentView.addSubview(positionLabel)
        
        let leftBtn = NSButton(frame: NSRect(x: 20, y: 60, width: 60, height: 25))
        leftBtn.title = "← Left"
        leftBtn.target = self
        leftBtn.action = #selector(moveLeft)
        contentView.addSubview(leftBtn)
        
        let rightBtn = NSButton(frame: NSRect(x: 90, y: 60, width: 60, height: 25))
        rightBtn.title = "Right →"
        rightBtn.target = self
        rightBtn.action = #selector(moveRight)
        contentView.addSubview(rightBtn)
        
        let upBtn = NSButton(frame: NSRect(x: 160, y: 60, width: 50, height: 25))
        upBtn.title = "↑ Up"
        upBtn.target = self
        upBtn.action = #selector(moveUp)
        contentView.addSubview(upBtn)
        
        let downBtn = NSButton(frame: NSRect(x: 220, y: 60, width: 60, height: 25))
        downBtn.title = "Down ↓"
        downBtn.target = self
        downBtn.action = #selector(moveDown)
        contentView.addSubview(downBtn)
        
        let resetBtn = NSButton(frame: NSRect(x: 20, y: 30, width: 100, height: 25))
        resetBtn.title = "Reset Position"
        resetBtn.target = self
        resetBtn.action = #selector(resetPosition)
        contentView.addSubview(resetBtn)
        
        let closeBtn = NSButton(frame: NSRect(x: 200, y: 10, width: 80, height: 25))
        closeBtn.title = "Close"
        closeBtn.target = self
        closeBtn.action = #selector(closeAdjustmentPanel)
        contentView.addSubview(closeBtn)
        
        adjustmentWindow?.contentView = contentView
        adjustmentWindow?.makeKeyAndOrderFront(nil)
    }
    
    @objc func closeAdjustmentPanel() {
        adjustmentWindow?.close()
        adjustmentWindow = nil
    }
    
    @objc func moveLeft() {
        adjustPosition(-10, 0)
    }
    
    @objc func moveRight() {
        adjustPosition(10, 0)
    }
    
    @objc func moveUp() {
        adjustPosition(0, -2)
    }
    
    @objc func moveDown() {
        adjustPosition(0, 2)
    }
    
    @objc func resetPosition() {
        savePosition(20, 5) // Default position - more centered
    }
    
    @objc func setYellowColor() {
        saveColor("yellow")
    }
    
    @objc func setWhiteColor() {
        saveColor("white")
    }
    
    @objc func setRedColor() {
        saveColor("red")
    }
    
    @objc func setGreenColor() {
        saveColor("green")
    }
    
    func adjustPosition(_ deltaX: Int, _ deltaY: Int) {
        let currentPos = loadPosition()
        let newX = max(0, currentPos.x + deltaX)
        let newY = max(-10, min(20, currentPos.y + deltaY)) // Allow range from -10 to 20
        savePosition(newX, newY)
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
    
    func savePosition(_ x: Int, _ y: Int) {
        let posFilePath = NSHomeDirectory() + "/.menubartext_position"
        let posData = ["x": x, "y": y]
        if let jsonData = try? JSONSerialization.data(withJSONObject: posData),
           let jsonString = String(data: jsonData, encoding: .utf8) {
            try? jsonString.write(toFile: posFilePath, atomically: true, encoding: .utf8)
        }
    }
    
    func saveColor(_ color: String) {
        let colorFilePath = NSHomeDirectory() + "/.menubartext_color"
        try? color.write(toFile: colorFilePath, atomically: true, encoding: .utf8)
    }
    
    @objc func quit() {
        NSApplication.shared.terminate(nil)
    }
    
    func checkTextOverlayStatus() {
        let task = Process()
        task.launchPath = "/usr/bin/pgrep"
        task.arguments = ["-f", "MenuBarTextOverlay"]
        
        let pipe = Pipe()
        task.standardOutput = pipe
        task.launch()
        task.waitUntilExit()
        
        isTextOverlayRunning = task.terminationStatus == 0
        updateMenuItems()
    }
    
    func updateMenuItems() {
        guard let menu = statusItem.menu else { return }
        
        if let startItem = menu.item(withTitle: "Start Text") {
            startItem.isEnabled = !isTextOverlayRunning
        }
        
        if let stopItem = menu.item(withTitle: "Stop Text") {
            stopItem.isEnabled = isTextOverlayRunning
        }
        
        // Update icon color
        if let button = statusItem.button {
            button.image?.isTemplate = true
            button.appearsDisabled = !isTextOverlayRunning
        }
    }
}

let app = NSApplication.shared
let delegate = MenuBarTextController()
app.delegate = delegate
app.run()