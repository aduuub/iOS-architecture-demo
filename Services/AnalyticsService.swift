import Foundation

protocol AnalyticsService {
    func track(_ event: String, properties: [String: Any])
}

extension AnalyticsService {
    func track(_ event: String) {
        track(event, properties: [:])
    }
}

final class ConsoleAnalyticsService: AnalyticsService {
    func track(_ event: String, properties: [String: Any]) {
        print("[Analytics] \(event)", properties.isEmpty ? "" : properties)
    }
}
