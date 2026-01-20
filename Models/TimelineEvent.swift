import Foundation

/// Represents a single event in the trading journal timeline
struct TimelineEvent: Identifiable, Codable, Equatable {
    let id: UUID
    let timestamp: Date
    let eventType: EventType
    var text: String?
    var screenshotAttachment: ScreenshotAttachment?
    var tradeLog: TradeLog?
    
    init(
        id: UUID = UUID(),
        timestamp: Date = Date(),
        eventType: EventType,
        text: String? = nil,
        screenshotAttachment: ScreenshotAttachment? = nil,
        tradeLog: TradeLog? = nil
    ) {
        self.id = id
        self.timestamp = timestamp
        self.eventType = eventType
        self.text = text
        self.screenshotAttachment = screenshotAttachment
        self.tradeLog = tradeLog
    }
}

/// Types of events that can appear in the timeline
enum EventType: String, Codable, CaseIterable {
    case note = "Note"
    case entry = "Entry"
    case exit = "Exit"
    case screenshot = "Screenshot"
    case aiInsight = "AI Insight"
    
    var displayName: String {
        rawValue
    }
}
