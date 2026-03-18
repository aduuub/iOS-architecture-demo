//
//  ContentViewModelFactory.swift
//  ViewModelPresentation
//

import Foundation

class RepositoryStore {

    let services: ServicesStore
    let resturant: RestaurantRepository

    init() {
        services = ServicesStore()
        resturant = RestaurantRepository(
            fetchResturants: services.resturant.fetchRestaurants
        )
    }
}
