import SwiftUI

/// Main timeline view displaying all journal events
struct TimelineView: View {
    @ObservedObject var viewModel: TimelineViewModel
    @State private var newNoteText: String = ""
    @FocusState private var isNoteFieldFocused: Bool
    
    var body: some View {
        VStack(spacing: 0) {
            // Header with add note input
            headerView
            
            Divider()
            
            // Timeline scroll view
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 16) {
                    if viewModel.events.isEmpty {
                        emptyStateView
                    } else {
                        ForEach(viewModel.events) { event in
                            TimelineEventRow(event: event)
                                .contextMenu {
                                    Button("Delete", role: .destructive) {
                                        viewModel.removeEvent(event)
                                    }
                                }
                        }
                    }
                }
                .padding()
            }
        }
        .background(Color(NSColor.windowBackgroundColor))
    }
    
    private var headerView: some View {
        HStack(spacing: 12) {
            TextField("Add a note...", text: $newNoteText, axis: .vertical)
                .textFieldStyle(.plain)
                .padding(8)
                .background(Color(NSColor.controlBackgroundColor))
                .cornerRadius(6)
                .focused($isNoteFieldFocused)
                .lineLimit(1...4)
                .onSubmit {
                    addNote()
                }
            
            Button("Add") {
                addNote()
            }
            .buttonStyle(.borderedProminent)
            .disabled(newNoteText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }
        .padding()
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 12) {
            Image(systemName: "tray")
                .font(.system(size: 48))
                .foregroundColor(.secondary)
            Text("No events yet")
                .font(.title3)
                .foregroundColor(.secondary)
            Text("Add a note to get started")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 60)
    }
    
    private func addNote() {
        let text = newNoteText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }
        
        viewModel.addNote(text: text)
        newNoteText = ""
        isNoteFieldFocused = false
    }
}

/// Individual timeline event row
struct TimelineEventRow: View {
    let event: TimelineEvent
    
    private var timeFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter
    }
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Timeline indicator
            VStack(spacing: 0) {
                Circle()
                    .fill(eventColor)
                    .frame(width: 10, height: 10)
                Rectangle()
                    .fill(Color.secondary.opacity(0.3))
                    .frame(width: 2)
                    .frame(maxHeight: .infinity)
            }
            .frame(width: 20)
            
            // Event content
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(event.eventType.displayName)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(eventColor)
                    
                    Spacer()
                    
                    Text(timeFormatter.string(from: event.timestamp))
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                if let text = event.text {
                    Text(text)
                        .font(.body)
                        .foregroundColor(.primary)
                }
                
                if let tradeLog = event.tradeLog {
                    TradeLogView(tradeLog: tradeLog)
                }
                
                if let screenshot = event.screenshotAttachment,
                   let image = screenshot.loadImage() {
                    Image(nsImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(maxHeight: 200)
                        .cornerRadius(6)
                }
            }
            
            Spacer()
        }
        .padding(.vertical, 8)
    }
    
    private var eventColor: Color {
        switch event.eventType {
        case .note:
            return .blue
        case .entry:
            return .green
        case .exit:
            return .red
        case .screenshot:
            return .purple
        case .aiInsight:
            return .orange
        }
    }
}

/// View for displaying trade log details
struct TradeLogView: View {
    let tradeLog: TradeLog
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(tradeLog.symbol)
                    .font(.headline)
                Text(tradeLog.direction.displayName)
                    .font(.subheadline)
                    .foregroundColor(tradeLog.direction == .long ? .green : .red)
            }
            
            HStack(spacing: 16) {
                Label("Entry: \(formatPrice(tradeLog.entryPrice))", systemImage: "arrow.up")
                if let exitPrice = tradeLog.exitPrice {
                    Label("Exit: \(formatPrice(exitPrice))", systemImage: "arrow.down")
                }
            }
            .font(.caption)
            .foregroundColor(.secondary)
            
            if let notes = tradeLog.notes {
                Text(notes)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding(.top, 4)
            }
        }
        .padding(8)
        .background(Color(NSColor.controlBackgroundColor))
        .cornerRadius(6)
    }
    
    private func formatPrice(_ price: Double) -> String {
        String(format: "%.2f", price)
    }
}
