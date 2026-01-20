import Foundation
import Combine

/// View model for the timeline view
class TimelineViewModel: ObservableObject {
    @Published private(set) var events: [TimelineEvent] = []
    
    private let store: TimelineStore
    private var cancellables = Set<AnyCancellable>()
    
    init(store: TimelineStore) {
        self.store = store
        
        // Observe changes to the store
        store.$events
            .receive(on: DispatchQueue.main)
            .assign(to: \.events, on: self)
            .store(in: &cancellables)
    }
    
    /// Add a simple text note to the timeline
    func addNote(text: String) {
        guard !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        
        let event = TimelineEvent(
            eventType: .note,
            text: text
        )
        store.add(event)
    }
    
    /// Remove an event from the timeline
    func removeEvent(_ event: TimelineEvent) {
        store.remove(event)
    }
}
