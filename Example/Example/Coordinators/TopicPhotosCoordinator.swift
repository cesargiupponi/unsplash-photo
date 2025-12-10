//
//  TopicPhotosCoordinator.swift
//  Example
//
//  Created by Cesar Giupponi on 12/09/25.
//

import UIKit
import UnsplashPhotoService

final class TopicPhotosCoordinator: Coordinator {
    var navigationController: UINavigationController
    private let topic: UnsplashTopic
    
    init(navigationController: UINavigationController, topic: UnsplashTopic) {
        self.navigationController = navigationController
        self.topic = topic
    }
    
    func start() {
        let viewController = TopicPhotosViewController(topic: topic)
        viewController.coordinator = self
        navigationController.pushViewController(viewController, animated: true)
    }
    
    func showPhotoDetails(photoID: String) {
        // Feature 3: Photo details navigation would be implemented here
        // let photoDetailsCoordinator = PhotoDetailsCoordinator(navigationController: navigationController, photoID: photoID)
        // photoDetailsCoordinator.start()
    }
}

