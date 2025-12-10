//
//  TopicsViewModel.swift
//  Example
//
//  Created by Cesar Giupponi on 12/09/25.
//

import Foundation
import UnsplashPhotoService

protocol TopicsViewModelDelegate: AnyObject {
    func didLoadTopics()
    func didFailToLoadTopics()
}

final class TopicsViewModel {
    
    weak var delegate: TopicsViewModelDelegate?
    
    private let photoService: PhotoServiceProtocol
    private(set) var topics: [UnsplashTopic] = []
    private(set) var isLoading = false


    var numberOfTopics: Int {
        return topics.count
    }

    init(photoService: PhotoServiceProtocol = PhotoService.shared) {
        self.photoService = photoService
    }
    
    func loadTopics() {
        guard !isLoading else { return }
        
        isLoading = true
        photoService.getTopics(page: 1) { [weak self] result in
            guard let self = self else { return }
            self.isLoading = false
            
            switch result {
            case .success(let topics):
                self.topics = topics
                self.delegate?.didLoadTopics()
            case .failure:
                self.delegate?.didFailToLoadTopics()
            }
        }
    }
    
    func topic(at index: Int) -> UnsplashTopic? {
        guard index >= 0 && index < topics.count else { return nil }
        return topics[index]
    }
}

