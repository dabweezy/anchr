import Foundation
import Combine

/// Manages persistence and retrieval of timeline events
class TimelineStore: ObservableObject {
    @Published private(set) var events: [TimelineEvent] = []
    
    private let storageURL: URL
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    
    init() {
        let appSupport = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        let bundleID = Bundle.main.bundleIdentifier ?? "com.anchr"
        let dataDir = appSupport.appendingPathComponent(bundleID)
        
        // Create directory if it doesn't exist
        try? FileManager.default.createDirectory(at: dataDir, withIntermediateDirectories: true)
        
        storageURL = dataDir.appendingPathComponent("timeline.json")
        
        encoder.dateEncodingStrategy = .iso8601
        decoder.dateDecodingStrategy = .iso8601
        
        load()
    }
    
    /// Load events from disk
    func load() {
        guard FileManager.default.fileExists(atPath: storageURL.path),
              let data = try? Data(contentsOf: storageURL),
              let loaded = try? decoder.decode([TimelineEvent].self, from: data) else {
            events = []
            return
        }
        events = loaded.sorted(by: { $0.timestamp > $1.timestamp })
    }
    
    /// Save events to disk
    private func save() {
        guard let data = try? encoder.encode(events) else { return }
        try? data.write(to: storageURL)
    }
    
    /// Add a new event to the timeline
    func add(_ event: TimelineEvent) {
        events.insert(event, at: 0)
        events.sort(by: { $0.timestamp > $1.timestamp })
        save()
    }
    
    /// Remove an event from the timeline
    func remove(_ event: TimelineEvent) {
        events.removeAll { $0.id == event.id }
        save()
    }
    
    /// Update an existing event
    func update(_ event: TimelineEvent) {
        guard let index = events.firstIndex(where: { $0.id == event.id }) else { return }
        events[index] = event
        events.sort(by: { $0.timestamp > $1.timestamp })
        save()
    }
}
