import SwiftUI

struct RestaurantSortMenuView: View {
    let selectedOption: SortOption
    let onSelectOption: (SortOption) -> Void

    var body: some View {
        Menu {
            ForEach(SortOption.allCases) { option in
                Button {
                    onSelectOption(option)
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
