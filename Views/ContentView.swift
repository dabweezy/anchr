import SwiftUI

/// Main content view of the application
struct ContentView: View {
    @StateObject private var store = TimelineStore()
    
    var body: some View {
        TimelineView(viewModel: TimelineViewModel(store: store))
            .frame(minWidth: 800, minHeight: 600)
    }
}
