//
//  SortOption.swift
//  ViewModelPresentation
//
//  Created by Adam Wareing on 19/3/2026.
//

import Foundation

enum SortOption: String, CaseIterable, Identifiable {
    case nameAscending = "Name (A-Z)"
    case nameDescending = "Name (Z-A)"
    case ratingDescending = "Highest Rated"
    case ratingAscending = "Lowest Rated"
    case priceAscending = "Price (Low to High)"
    case priceDescending = "Price (High to Low)"

    var id: String { rawValue }
}
