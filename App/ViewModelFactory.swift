//
//  ViewModelFactory.swift
//  ViewModelPresentation
//
//  Created by Adam Wareing on 19/3/2026.
//

extension RestaurantListViewModel {
    convenience init(repositories: RepositoryStore, analytics: any AnalyticsService, navigationService: NavigationService) {
        self.init(
            fetchResturants: repositories.services.resturant.fetchRestaurants,
            analytics: analytics,
            navigationService: navigationService
        )
    }
}
