import SwiftUI

@main
struct ViewModelPresentationApp: App {

    let repositories = RepositoryStore()
    @State private var navigationService = NavigationService()

    var body: some Scene {
        WindowGroup {
            RestaurantListView(
                viewModel: RestaurantListViewModel(repositories: repositories, analytics: ConsoleAnalyticsService())
            )
            .environment(\.navigationService, navigationService)
        }
    }
}
