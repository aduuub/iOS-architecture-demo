import SwiftUI

struct RestaurantSortMenuView: View {
    @Binding var selectedOption: SortOption
    @Environment(\.analyticsService) private var analytics

    var body: some View {
        Menu {
            ForEach(SortOption.allCases) { option in
                Button {
                    selectedOption = option
                    analytics.track("sort_option_changed", properties: ["option": option.rawValue])
                } label: {
                    HStack {
                        Text(option.rawValue)
                        if selectedOption == option {
                            Image(systemName: "checkmark")
                        }
                    }
                }
            }
        } label: {
            Label("Sort", systemImage: "arrow.up.arrow.down")
        }
    }
}
