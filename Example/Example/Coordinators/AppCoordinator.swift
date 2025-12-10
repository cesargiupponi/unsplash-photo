//
//  AppCoordinator.swift
//  Example
//
//  Created by Cesar Giupponi on 12/09/25.
//

import UIKit

final class AppCoordinator: Coordinator {
    var navigationController: UINavigationController
    private var topicsCoordinator: TopicsCoordinator?
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func start() {
        topicsCoordinator = TopicsCoordinator(navigationController: navigationController)
        topicsCoordinator?.start()
    }
}

