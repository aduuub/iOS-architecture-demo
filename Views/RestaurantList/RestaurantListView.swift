import SwiftUI

struct RestaurantListView: View {
    @Bindable var viewModel: RestaurantListViewModel

    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.state {
                case .loading:
                    ProgressView("Loading...")
                case .loaded:
                    List {
                        RestaurantFiltersSectionView(
                            filterCriteria: $viewModel.filterCriteria,
                            availableCuisines: viewModel.availableCuisines,
                            onToggleCuisine: viewModel.toggleCuisineFilter,
                            onTogglePriceLevel: viewModel.togglePriceFilter,
                            onClearFilters: viewModel.clearFilters
                        )
                        restaurantsSection
                    }
                case .error(let message):
                    ErrorView(message: message) {
                        Task {
                            await viewModel.loadData()
                        }
                    }
                }
            }
            .navigationTitle("Restaurants")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    RestaurantSortMenuView(
                        selectedOption: viewModel.sortOption,
                        onSelectOption: viewModel.changeSortOption
                    )
                }
            }
            .searchable(text: $viewModel.filterCriteria.searchText, prompt: "Search restaurants...")
            .refreshable {
                await viewModel.refreshData()
            }
        }
        .task {
            await viewModel.loadData()
        }
    }

    private var restaurantsSection: some View {
        Section("Restaurants (\(viewModel.filteredAndSortedRestaurants.count))") {
            ForEach(viewModel.filteredAndSortedRestaurants) { restaurant in
                RestaurantRowView(restaurant: restaurant, onNavigate: viewModel.navigateTo)
            }
        }
    }
}

#Preview {
    let viewModel = RestaurantListViewModel(
        fetchResturants: {},
        getRestaurants: { (_,_) in [] },
        analytics: ConsoleAnalyticsService(),
        navigationService: NavigationService()
    )
    RestaurantListView(viewModel: viewModel)
}
