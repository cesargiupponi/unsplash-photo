//
//  TopicsCoordinator.swift
//  Example
//
//  Created by Cesar Giupponi on 12/09/25.
//

import UIKit
import UnsplashPhotoService

final class TopicsCoordinator: Coordinator {
    var navigationController: UINavigationController
    private var topicPhotosCoordinator: TopicPhotosCoordinator?
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func start() {
        let viewController = TopicsViewController()
        viewController.coordinator = self
        navigationController.pushViewController(viewController, animated: false)
    }
    
    func showTopicPhotos(topic: UnsplashTopic) {
        topicPhotosCoordinator = TopicPhotosCoordinator(navigationController: navigationController, topic: topic)
        topicPhotosCoordinator?.start()
    }
}

