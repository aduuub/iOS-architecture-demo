//
//  FilterCriteria.swift
//  ViewModelPresentation
//
//  Created by Adam Wareing on 19/3/2026.
//

import Foundation

struct FilterCriteria: Equatable {
    var searchText: String = ""
    var minRating: Double = 0
    var selectedCuisines: Set<String> = []
    var showOnlyOpen: Bool = false
    var selectedPriceLevels: Set<Restaurant.PriceLevel> = []
}
