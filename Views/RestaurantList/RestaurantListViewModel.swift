import Foundation

@MainActor
@Observable
final class RestaurantListViewModel {

    private let fetchResturants: () async throws -> [Restaurant]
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
        let filtered = filter(restaurants, with: filterCriteria)
        return sort(filtered, by: sortOption)
    }

    init(
        fetchResturants: @escaping () async throws -> [Restaurant],
        analytics: any AnalyticsService,
        navigationService: NavigationService
    ) {
        self.fetchResturants = fetchResturants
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
            restaurants = try await fetchResturants()
            state = .loaded
        } catch {
            state = .error(error.localizedDescription)
        }
    }

    // MARK: - Filtering

    private func filter(_ restaurants: [Restaurant], with criteria: FilterCriteria) -> [Restaurant] {
        restaurants.filter { restaurant in
            matchesSearchText(restaurant, searchText: criteria.searchText) &&
            matchesMinRating(restaurant, minRating: criteria.minRating) &&
            matchesCuisineFilter(restaurant, cuisines: criteria.selectedCuisines) &&
            matchesOpenFilter(restaurant, showOnlyOpen: criteria.showOnlyOpen) &&
            matchesPriceFilter(restaurant, priceLevels: criteria.selectedPriceLevels)
        }
    }

    private func matchesSearchText(_ restaurant: Restaurant, searchText: String) -> Bool {
        guard !searchText.isEmpty else { return true }
        let search = searchText.lowercased()
        return restaurant.name.lowercased().contains(search) ||
               restaurant.cuisine.lowercased().contains(search) ||
               restaurant.address.lowercased().contains(search)
    }

    private func matchesMinRating(_ restaurant: Restaurant, minRating: Double) -> Bool {
        restaurant.rating >= minRating
    }

    private func matchesCuisineFilter(_ restaurant: Restaurant, cuisines: Set<String>) -> Bool {
        guard !cuisines.isEmpty else { return true }
        return cuisines.contains(restaurant.cuisine)
    }

    private func matchesOpenFilter(_ restaurant: Restaurant, showOnlyOpen: Bool) -> Bool {
        guard showOnlyOpen else { return true }
        return restaurant.isOpen
    }

    private func matchesPriceFilter(_ restaurant: Restaurant, priceLevels: Set<Restaurant.PriceLevel>) -> Bool {
        guard !priceLevels.isEmpty else { return true }
        return priceLevels.contains(restaurant.priceLevel)
    }

    // MARK: - Sorting

    private func sort(_ restaurants: [Restaurant], by option: SortOption) -> [Restaurant] {
        switch option {
        case .nameAscending:
            return restaurants.sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
        case .nameDescending:
            return restaurants.sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedDescending }
        case .ratingDescending:
            return restaurants.sorted { $0.rating > $1.rating }
        case .ratingAscending:
            return restaurants.sorted { $0.rating < $1.rating }
        case .priceAscending:
            return restaurants.sorted { $0.priceLevel.sortOrder < $1.priceLevel.sortOrder }
        case .priceDescending:
            return restaurants.sorted { $0.priceLevel.sortOrder > $1.priceLevel.sortOrder }
        }
    }
}

extension Restaurant.PriceLevel {
    var sortOrder: Int {
        switch self {
        case .budget: return 1
        case .moderate: return 2
        case .expensive: return 3
        case .luxury: return 4
        }
    }
}
