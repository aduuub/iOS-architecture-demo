//
//  Models.swift
//  ViewModelPresentation
//
//  Created by Adam Wareing on 18/3/2026.
//

import Foundation

struct Restaurant: Identifiable, Equatable, Hashable {
    let id: Int
    let name: String
    let cuisine: String
    let rating: Double
    let priceLevel: PriceLevel
    let address: String
    let isOpen: Bool

    enum PriceLevel: String, CaseIterable {
        case budget = "$"
        case moderate = "$$"
        case expensive = "$$$"
        case luxury = "$$$$"
    }
}
