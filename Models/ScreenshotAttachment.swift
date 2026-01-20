import Foundation
import AppKit

/// Represents a screenshot attached to a timeline event
struct ScreenshotAttachment: Codable, Equatable {
    let id: UUID
    let fileName: String
    let timestamp: Date
    
    init(id: UUID = UUID(), fileName: String, timestamp: Date = Date()) {
        self.id = id
        self.fileName = fileName
        self.timestamp = timestamp
    }
    
    /// Returns the file URL for the screenshot
    var fileURL: URL {
        ScreenshotManager.screenshotsDirectory.appendingPathComponent(fileName)
    }
    
    /// Loads the NSImage from disk
    func loadImage() -> NSImage? {
        NSImage(contentsOf: fileURL)
    }
}

/// Manages screenshot storage and retrieval
struct ScreenshotManager {
    static var screenshotsDirectory: URL {
        let appSupport = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        let bundleID = Bundle.main.bundleIdentifier ?? "com.anchr"
        let dir = appSupport.appendingPathComponent(bundleID).appendingPathComponent("Screenshots")
        
        // Create directory if it doesn't exist
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        
        return dir
    }
    
    /// Saves an image and returns a ScreenshotAttachment
    static func save(_ image: NSImage) -> ScreenshotAttachment? {
        let fileName = UUID().uuidString + ".png"
        let url = screenshotsDirectory.appendingPathComponent(fileName)
        
        guard let tiffData = image.tiffRepresentation,
              let bitmapImage = NSBitmapImageRep(data: tiffData),
              let pngData = bitmapImage.representation(using: .png, properties: [:]) else {
            return nil
        }
        
        do {
            try pngData.write(to: url)
            return ScreenshotAttachment(fileName: fileName)
        } catch {
            return nil
        }
    }
}
