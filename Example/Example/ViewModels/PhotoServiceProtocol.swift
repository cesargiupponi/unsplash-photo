//
//  PhotoServiceProtocol.swift
//  Example
//
//  Created by Cesar Giupponi on 12/09/25.
//

import Foundation
import UnsplashPhotoService

protocol PhotoServiceProtocol {
    func getTopics(page: Int, completion: @escaping (Result<[UnsplashTopic], Error>) -> Void)
    func getTopicPhotos(topicID: String, page: Int, completion: @escaping (Result<[UnsplashPhoto], Error>) -> Void)
}

extension PhotoService: PhotoServiceProtocol {}

