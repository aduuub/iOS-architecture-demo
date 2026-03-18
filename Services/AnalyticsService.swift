import Foundation
import SwiftUI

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

private struct AnalyticsServiceKey: EnvironmentKey {
    static let defaultValue: any AnalyticsService = ConsoleAnalyticsService()
}

extension EnvironmentValues {
    var analyticsService: any AnalyticsService {
        get { self[AnalyticsServiceKey.self] }
        set { self[AnalyticsServiceKey.self] = newValue }
    }
}
