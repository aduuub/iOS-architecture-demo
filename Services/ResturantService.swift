//
//  ResturantService.swift
//  ViewModelPresentation
//
//  Created by Adam Wareing on 19/3/2026.
//

class ResturantService {

    func fetchRestaurants() async throws -> [Restaurant] {
        try await Task.sleep(for: .seconds(0.5))

        return [
            Restaurant(id: 1, name: "The Golden Dragon", cuisine: "Chinese", rating: 4.5, priceLevel: .moderate, address: "123 Main St", isOpen: true),
            Restaurant(id: 2, name: "Bella Italia", cuisine: "Italian", rating: 4.8, priceLevel: .expensive, address: "456 Oak Ave", isOpen: true),
            Restaurant(id: 3, name: "Sakura Sushi", cuisine: "Japanese", rating: 4.6, priceLevel: .expensive, address: "789 Cherry Ln", isOpen: false),
            Restaurant(id: 4, name: "Taco Fiesta", cuisine: "Mexican", rating: 4.2, priceLevel: .budget, address: "321 Elm St", isOpen: true),
            Restaurant(id: 5, name: "Le Petit Bistro", cuisine: "French", rating: 4.9, priceLevel: .luxury, address: "555 Wine Way", isOpen: true),
            Restaurant(id: 6, name: "Curry House", cuisine: "Indian", rating: 4.4, priceLevel: .moderate, address: "777 Spice Rd", isOpen: true),
            Restaurant(id: 7, name: "Greek Islands", cuisine: "Greek", rating: 4.3, priceLevel: .moderate, address: "888 Ocean Dr", isOpen: false),
            Restaurant(id: 8, name: "BBQ Pit", cuisine: "American", rating: 4.1, priceLevel: .budget, address: "999 Smoke Ave", isOpen: true),
            Restaurant(id: 9, name: "Pho Paradise", cuisine: "Vietnamese", rating: 4.7, priceLevel: .budget, address: "111 Noodle St", isOpen: true),
            Restaurant(id: 10, name: "Seoul Kitchen", cuisine: "Korean", rating: 4.5, priceLevel: .moderate, address: "222 Kimchi Ln", isOpen: true),
            Restaurant(id: 11, name: "The Steakhouse", cuisine: "American", rating: 4.6, priceLevel: .luxury, address: "333 Prime Blvd", isOpen: true),
            Restaurant(id: 12, name: "Mediterranean Grill", cuisine: "Greek", rating: 4.4, priceLevel: .moderate, address: "444 Olive Way", isOpen: false),
        ]
    }

}
