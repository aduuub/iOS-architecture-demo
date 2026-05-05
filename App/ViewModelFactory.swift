//
//  ViewModelFactory.swift
//  ViewModelPresentation
//
//  Created by Adam Wareing on 19/3/2026.
//

extension RestaurantListViewModel {
    convenience init(repositories: RepositoryStore, analytics: any AnalyticsService) {
        self.init(
            fetchResturants: repositories.resturant.fetchData,
            getRestaurants: repositories.resturant.restaurants,
            analytics: analytics
        )
    }
}
