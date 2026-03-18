//
//  RestaurantRepository.swift
//  ViewModelPresentation
//

import Foundation

final class RestaurantRepository {

    private let _fetchResturants: () async throws -> [Restaurant]

    private(set) var restaurants: [Restaurant] = []

    init(fetchResturants: @escaping () async throws -> [Restaurant]) {
        self._fetchResturants = fetchResturants
    }

    // MARK: - Fetching

    func fetchData() async throws {
        restaurants = try await _fetchResturants()
    }

    // MARK: - Filtering & Sorting

    func restaurants(with criteria: FilterCriteria, sortOption: SortOption) -> [Restaurant] {
        let filtered = filter(restaurants, with: criteria)
        return sort(filtered, by: sortOption)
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

    // MARK: - Filter Helpers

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
