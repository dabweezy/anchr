import SwiftUI

@main
struct ANCHRApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .windowStyle(.automatic)
        .defaultSize(width: 1000, height: 700)
        .commands {
            CommandGroup(replacing: .newItem) {
                // Custom menu items can go here later
            }
        }
    }
}
