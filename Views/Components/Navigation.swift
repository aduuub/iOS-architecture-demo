import SwiftUI

@Observable
final class NavigationService {
    var path = NavigationPath()

    func navigate(to restaurant: Restaurant) {
        path.append(restaurant)
    }
}

private struct NavigationServiceKey: EnvironmentKey {
    static let defaultValue = NavigationService()
}

extension EnvironmentValues {
    var navigationService: NavigationService {
        get { self[NavigationServiceKey.self] }
        set { self[NavigationServiceKey.self] = newValue }
    }
}
