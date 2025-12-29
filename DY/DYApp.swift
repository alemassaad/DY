//
//  DYApp.swift
//  DY
//
//  Created by Alessandro Massaad on 06/04/2024.
//

import SwiftUI

@main
struct YearDayApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        Settings {
            Text("Settings not available.")
        }
    }
}

class AppDelegate: NSObject, NSApplicationDelegate {
    var statusBarItem: NSStatusItem!
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        self.statusBarItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)

        if let button = self.statusBarItem.button {
            button.title = calculateDate()

            // Update every hour as a fallback
            Timer.scheduledTimer(withTimeInterval: 3600, repeats: true) { _ in
                button.title = self.calculateDate()
            }

            // Update immediately when Mac wakes from sleep
            NSWorkspace.shared.notificationCenter.addObserver(
                forName: NSWorkspace.didWakeNotification,
                object: nil,
                queue: .main
            ) { _ in
                button.title = self.calculateDate()
            }
        }
    }
    
    func calculateDate() -> String {
        let currentYear = Calendar.current.component(.year, from: Date())
        let dayOfYear = Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 0
        let yearCount = currentYear - 2023 // Since 2024 is year 1
        return "Year \(yearCount), Day \(dayOfYear)"
    }
}
