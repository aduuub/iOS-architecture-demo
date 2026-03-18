import SwiftUI

struct RestaurantRowView: View {
    let restaurant: Restaurant
    @Environment(\.navigationService) private var navigationService

    var body: some View {
        Button {
            navigationService.navigate(to: restaurant)
        } label: {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(restaurant.name)
                    .font(.headline)
                Spacer()
                Text(restaurant.isOpen ? "Open" : "Closed")
                    .font(.caption)
                    .fontWeight(.medium)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(restaurant.isOpen ? .green.opacity(0.2) : .red.opacity(0.2))
                    .foregroundStyle(restaurant.isOpen ? .green : .red)
                    .clipShape(Capsule())
            }

            Text(restaurant.cuisine)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            HStack {
                Label(String(format: "%.1f", restaurant.rating), systemImage: "star.fill")
                    .foregroundStyle(.orange)

                Text(restaurant.priceLevel.rawValue)
                    .fontWeight(.medium)

                Spacer()

                Text(restaurant.address)
                    .foregroundStyle(.secondary)
            }
            .font(.caption)
        }
        .padding(.vertical, 4)
        }
        .buttonStyle(.plain)
    }
}
