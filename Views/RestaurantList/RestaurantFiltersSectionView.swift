import SwiftUI

struct RestaurantFiltersSectionView: View {
    @Binding var filterCriteria: FilterCriteria
    let availableCuisines: [String]
    let onToggleCuisine: (String) -> Void
    let onTogglePriceLevel: (Restaurant.PriceLevel) -> Void
    let onClearFilters: () -> Void

    var body: some View {
        Section("Filters") {
            HStack {
                Text("Min Rating: \(String(format: "%.1f", filterCriteria.minRating))")
                Slider(value: $filterCriteria.minRating, in: 0...5, step: 0.5)
            }

            Toggle("Open Now Only", isOn: $filterCriteria.showOnlyOpen)

            if !availableCuisines.isEmpty {
                DisclosureGroup("Cuisines (\(filterCriteria.selectedCuisines.count) selected)") {
                    ForEach(availableCuisines, id: \.self) { cuisine in
                        Button {
                            onToggleCuisine(cuisine)
                        } label: {
                            HStack {
                                Text(cuisine)
                                    .foregroundStyle(.primary)
                                Spacer()
                                if filterCriteria.selectedCuisines.contains(cuisine) {
                                    Image(systemName: "checkmark")
                                        .foregroundStyle(.blue)
                                }
                            }
                        }
                    }
                }
            }

            DisclosureGroup("Price Level (\(filterCriteria.selectedPriceLevels.count) selected)") {
                ForEach(Restaurant.PriceLevel.allCases, id: \.self) { level in
                    Button {
                        onTogglePriceLevel(level)
                    } label: {
                        HStack {
                            Text(level.rawValue)
                                .foregroundStyle(.primary)
                            Spacer()
                            if filterCriteria.selectedPriceLevels.contains(level) {
                                Image(systemName: "checkmark")
                                    .foregroundStyle(.blue)
                            }
                        }
                    }
                }
            }

            if filterCriteria != FilterCriteria() {
                Button("Clear Filters", role: .destructive) {
                    onClearFilters()
                }
            }
        }
    }
}
