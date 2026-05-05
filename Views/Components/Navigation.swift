import Foundation
import SwiftUI

@Observable
final class NavigationService {
    var path = NavigationPath()

    func navigate(to restaurant: Restaurant) {
        path.append(restaurant)
    }
}
