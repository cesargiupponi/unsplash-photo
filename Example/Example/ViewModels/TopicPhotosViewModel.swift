//
//  TopicPhotosViewModel.swift
//  Example
//
//  Created by Cesar Giupponi on 12/09/25.
//

import Foundation
import UnsplashPhotoService

protocol TopicPhotosViewModelDelegate: AnyObject {
    func didLoadPhotos()
    func didFailToLoadPhotos()
}

final class TopicPhotosViewModel {
    
    weak var delegate: TopicPhotosViewModelDelegate?
    
    private let photoService: PhotoServiceProtocol
    private(set) var photos: [UnsplashPhoto] = []
    private(set) var isLoading = false
    private(set) var topic: UnsplashTopic
    private var currentPage = 1

    var numberOfPhotos: Int {
        return photos.count
    }

    var topicTitle: String {
        return topic.title
    }

    init(topic: UnsplashTopic, photoService: PhotoServiceProtocol = PhotoService.shared) {
        self.topic = topic
        self.photoService = photoService
    }
    
    func loadPhotos() {
        guard !isLoading else { return }
        
        isLoading = true
        photoService.getTopicPhotos(topicID: topic.id, page: currentPage) { [weak self] result in
            guard let self = self else { return }
            self.isLoading = false
            
            switch result {
            case .success(let photos):
                self.photos = photos
                self.delegate?.didLoadPhotos()
            case .failure:
                self.delegate?.didFailToLoadPhotos()
            }
        }
    }
    
    func photo(at index: Int) -> UnsplashPhoto? {
        guard index >= 0 && index < photos.count else { return nil }
        return photos[index]
    }
}
