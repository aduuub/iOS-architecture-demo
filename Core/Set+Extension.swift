//
//  Set+Extension.swift
//  ViewModelPresentation
//
//  Created by Adam Wareing on 19/3/2026.
//

extension Set {
    mutating func toggle(_ element: Element) {
        if contains(element) {
            remove(element)
        } else {
            insert(element)
        }
    }
}
