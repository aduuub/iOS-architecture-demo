//
//  ViewState.swift
//  ViewModelPresentation
//
//  Created by Adam Wareing on 19/3/2026.
//

enum ViewState: Equatable {
    case loading
    case loaded
    case error(String)
}
