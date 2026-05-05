import Foundation

@MainActor
@Observable
final class RestaurantListViewModel {

    private let fetchResturants: () async throws -> Void
    private let getRestaurants: (FilterCriteria, SortOption) -> [Restaurant]
    private let analytics: any AnalyticsService
    private let navigationService: NavigationService

    private(set) var restaurants: [Restaurant] = []
    private(set) var state: ViewState = .loading

    private(set) var sortOption: SortOption = .ratingDescending
    var filterCriteria = FilterCriteria()

    var availableCuisines: [String] {
        Array(Set(restaurants.map { $0.cuisine })).sorted()
    }

    var filteredAndSortedRestaurants: [Restaurant] {
        getRestaurants(filterCriteria, sortOption)
    }

    init(
        fetchResturants: @escaping () async throws -> Void,
        getRestaurants: @escaping (FilterCriteria, SortOption) -> [Restaurant],
        analytics: any AnalyticsService,
        navigationService: NavigationService
    ) {
        self.fetchResturants = fetchResturants
        self.getRestaurants = getRestaurants
        self.analytics = analytics
        self.navigationService = navigationService
    }

    func navigateTo(_ restaurant: Restaurant) {
        navigationService.navigate(to: restaurant)
    }

    func loadData() async {
        await performLoad()
        analytics.track("restaurant_list_viewed")
    }

    func refreshData() async {
        await performLoad()
        analytics.track("restaurant_list_refreshed")
    }

    func changeSortOption(_ option: SortOption) {
        sortOption = option
        analytics.track("sort_option_changed", properties: ["option": option.rawValue])
    }

    func clearFilters() {
        filterCriteria = FilterCriteria()
    }

    func toggleCuisineFilter(_ cuisine: String) {
        filterCriteria.selectedCuisines.toggle(cuisine)
    }

    func togglePriceFilter(_ priceLevel: Restaurant.PriceLevel) {
        filterCriteria.selectedPriceLevels.toggle(priceLevel)
    }

    private func performLoad() async {
        state = .loading

        do {
            try await fetchResturants()
            state = .loaded
        } catch {
            state = .error(error.localizedDescription)
        }
    }
}
