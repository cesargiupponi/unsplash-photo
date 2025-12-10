//
//  MockPhotoService.swift
//  ExampleTests
//
//  Created by Cesar Giupponi on 12/09/25.
//

import Foundation
import UnsplashPhotoService
@testable import Example

final class MockPhotoService: PhotoServiceProtocol {
    
    var getTopicsResult: Result<[UnsplashTopic], Error>?
    var getTopicPhotosResult: Result<[UnsplashPhoto], Error>?
    
    var getTopicsCallCount = 0
    var getTopicPhotosCallCount = 0
    var lastTopicID: String?
    var lastPage: Int?
    
    func getTopics(page: Int = 1, completion: @escaping (Result<[UnsplashTopic], Error>) -> Void) {
        getTopicsCallCount += 1
        lastPage = page
        
        if let result = getTopicsResult {
            DispatchQueue.main.async {
                completion(result)
            }
        }
    }
    
    func getTopicPhotos(topicID: String, page: Int = 1, completion: @escaping (Result<[UnsplashPhoto], Error>) -> Void) {
        getTopicPhotosCallCount += 1
        lastTopicID = topicID
        lastPage = page
        
        if let result = getTopicPhotosResult {
            DispatchQueue.main.async {
                completion(result)
            }
        }
    }
}

