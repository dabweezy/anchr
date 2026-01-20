import Foundation

/// Represents a trade entry in the journal
struct TradeLog: Identifiable, Codable, Equatable {
    let id: UUID
    var symbol: String
    var direction: TradeDirection
    var entryPrice: Double
    var exitPrice: Double?
    var notes: String?
    
    init(
        id: UUID = UUID(),
        symbol: String,
        direction: TradeDirection,
        entryPrice: Double,
        exitPrice: Double? = nil,
        notes: String? = nil
    ) {
        self.id = id
        self.symbol = symbol
        self.direction = direction
        self.entryPrice = entryPrice
        self.exitPrice = exitPrice
        self.notes = notes
    }
}

/// Direction of a trade
enum TradeDirection: String, Codable, CaseIterable {
    case long = "Long"
    case short = "Short"
    
    var displayName: String {
        rawValue
    }
}
