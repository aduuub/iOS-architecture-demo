import Foundation

@MainActor
@Observable
final class RestaurantListViewModel {

    private let fetchResturants: () async throws -> Void
    private let getRestaurants: (FilterCriteria, SortOption) -> [Restaurant]

    private(set) var restaurants: [Restaurant] = []
    private(set) var state: ViewState = .loading

    var sortOption: SortOption = .ratingDescending
    var filterCriteria = FilterCriteria()

    var availableCuisines: [String] {
        Array(Set(restaurants.map { $0.cuisine })).sorted()
    }

    var filteredAndSortedRestaurants: [Restaurant] {
        getRestaurants(filterCriteria, sortOption)
    }

    init(
        fetchResturants: @escaping () async throws -> Void,
        getRestaurants: @escaping (FilterCriteria, SortOption) -> [Restaurant]
    ) {
        self.fetchResturants = fetchResturants
        self.getRestaurants = getRestaurants
    }

    func loadData() async {
        state = .loading

        do {
            try await fetchResturants()
            state = .loaded
        } catch {
            state = .error(error.localizedDescription)
        }
    }

    func refreshData() async {
        await loadData()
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
}
