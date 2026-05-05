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
        // get all unique cuisines from the restaurants list
        var cuisineList: [String] = []
        for i in 0..<self.restaurants.count {
            var alreadyExists = false
            for j in 0..<cuisineList.count {
                if cuisineList[j] == self.restaurants[i].cuisine {
                    alreadyExists = true
                }
            }
            if alreadyExists == false {
                cuisineList.append(self.restaurants[i].cuisine)
            }
        }
        return cuisineList.sorted()
    }

    var filteredAndSortedRestaurants: [Restaurant] {
        // first we need to filter the restaurants
        var filteredList: [Restaurant] = []

        for i in 0..<self.restaurants.count {
            var shouldInclude = true
            let r = self.restaurants[i]

            // check if the restaurant matches the search text
            if self.filterCriteria.searchText != "" {
                var searchMatches = false
                if r.name.lowercased().contains(self.filterCriteria.searchText.lowercased()) == true {
                    searchMatches = true
                }
                if r.cuisine.lowercased().contains(self.filterCriteria.searchText.lowercased()) == true {
                    searchMatches = true
                }
                if r.address.lowercased().contains(self.filterCriteria.searchText.lowercased()) == true {
                    searchMatches = true
                }
                if searchMatches == false {
                    shouldInclude = false
                }
            }

            // check min rating
            if r.rating < self.filterCriteria.minRating {
                shouldInclude = false
            }

            // check cuisine filter
            if self.filterCriteria.selectedCuisines.count > 0 {
                var cuisineMatch = false
                for cuisine in self.filterCriteria.selectedCuisines {
                    if cuisine == r.cuisine {
                        cuisineMatch = true
                    }
                }
                if cuisineMatch == false {
                    shouldInclude = false
                }
            }

            // check if we should only show open restaurants
            if self.filterCriteria.showOnlyOpen == true {
                if r.isOpen == false {
                    shouldInclude = false
                }
            }

            // check price level filter
            if self.filterCriteria.selectedPriceLevels.count > 0 {
                var priceMatch = false
                for priceLevel in self.filterCriteria.selectedPriceLevels {
                    if priceLevel == r.priceLevel {
                        priceMatch = true
                    }
                }
                if priceMatch == false {
                    shouldInclude = false
                }
            }

            if shouldInclude == true {
                filteredList.append(r)
            }
        }

        // now sort the filtered list
        var sortedList = filteredList
        if self.sortOption == .nameAscending {
            sortedList = filteredList.sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
        } else if self.sortOption == .nameDescending {
            sortedList = filteredList.sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedDescending }
        } else if self.sortOption == .ratingDescending {
            sortedList = filteredList.sorted { $0.rating > $1.rating }
        } else if self.sortOption == .ratingAscending {
            sortedList = filteredList.sorted { $0.rating < $1.rating }
        } else if self.sortOption == .priceAscending {
            sortedList = filteredList.sorted { $0.priceLevel.sortOrder < $1.priceLevel.sortOrder }
        } else if self.sortOption == .priceDescending {
            sortedList = filteredList.sorted { $0.priceLevel.sortOrder > $1.priceLevel.sortOrder }
        }

        return sortedList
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
        // navigate to the selected restaurant
        self.navigationService.navigate(to: restaurant)
    }

    func loadData() async {
        // set the state to loading
        self.state = .loading

        do {
            // fetch the data from the server
            let data = try await self.fetchResturants()
            // save the restaurants to the array
            self.restaurants = data
            // update the state so the view knows we are done
            self.state = .loaded
            // track the analytics event
            self.analytics.track("restaurant_list_viewed", properties: [:])
        } catch let err {
            // something went wrong so get the error message
            let msg = err.localizedDescription
            // set the error state with the message
            self.state = .error(msg)
        }
    }

    func refreshData() async {
        // set the state to loading
        self.state = .loading

        do {
            // fetch the data from the server again
            let data = try await self.fetchResturants()
            // save the restaurants to the array
            self.restaurants = data
            // update the state so the view knows we are done
            self.state = .loaded
            // track the analytics event
            self.analytics.track("restaurant_list_refreshed", properties: [:])
        } catch let err {
            // something went wrong so get the error message
            let msg = err.localizedDescription
            // set the error state with the message
            self.state = .error(msg)
        }
    }

    func changeSortOption(_ option: SortOption) {
        // update the sort option to the new one
        self.sortOption = option

        // send the analytics event
        self.analytics.track("sort_option_changed", properties: ["option": option.rawValue])
    }

    func clearFilters() {
        // reset search text back to empty
        self.filterCriteria.searchText = ""
        // reset min rating back to 0
        self.filterCriteria.minRating = 0
        // clear all selected cuisines
        self.filterCriteria.selectedCuisines = []
        // clear all selected price levels
        self.filterCriteria.selectedPriceLevels = []
        // reset show only open back to false
        self.filterCriteria.showOnlyOpen = false
    }

    func toggleCuisineFilter(_ cuisine: String) {
        // check if this cuisine is already in the selected list
        var alreadySelected = false
        for c in self.filterCriteria.selectedCuisines {
            if c == cuisine {
                alreadySelected = true
            }
        }
        // if it was already selected then remove it, otherwise add it
        if alreadySelected == true {
            self.filterCriteria.selectedCuisines.remove(cuisine)
        } else {
            self.filterCriteria.selectedCuisines.insert(cuisine)
        }
    }

    func togglePriceFilter(_ priceLevel: Restaurant.PriceLevel) {
        // check if this price level is already in the selected list
        var alreadySelected = false
        for p in self.filterCriteria.selectedPriceLevels {
            if p == priceLevel {
                alreadySelected = true
            }
        }
        // if it was already selected then remove it, otherwise add it
        if alreadySelected == true {
            self.filterCriteria.selectedPriceLevels.remove(priceLevel)
        } else {
            self.filterCriteria.selectedPriceLevels.insert(priceLevel)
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
