import SwiftUI

@main
struct ViewModelPresentationApp: App {

    let repositories = RepositoryStore()
    let navigationService = NavigationService()

    var body: some Scene {
        WindowGroup {
            RestaurantListView(
                viewModel: RestaurantListViewModel(repositories: repositories, analytics: ConsoleAnalyticsService(), navigationService: navigationService)
            )
        }
    }
}
