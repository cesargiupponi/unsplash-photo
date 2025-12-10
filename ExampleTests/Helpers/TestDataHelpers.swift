//
//  TestDataHelpers.swift
//  ExampleTests
//
//  Created by Cesar Giupponi on 12/09/25.
//

import Foundation
import UnsplashPhotoService

enum TestDataHelpers {
    
    static func createMockTopics() -> [UnsplashTopic] {
        let jsonString = """
        [
          {
            "id": "topic1",
            "slug": "test-topic-1",
            "title": "Test Topic 1",
            "description": "Test description 1",
            "published_at": "2023-01-01T00:00:00Z",
            "updated_at": "2023-01-01T00:00:00Z",
            "starts_at": null,
            "ends_at": null,
            "only_submissions_after": null,
            "visibility": "public",
            "featured": true,
            "total_photos": 10,
            "status": "open",
            "owners": [
              {
                "id": "user1",
                "username": "testuser",
                "first_name": "Test",
                "last_name": "User",
                "name": "Test User",
                "profile_image": {
                  "small": "https://example.com/small.jpg",
                  "medium": "https://example.com/medium.jpg",
                  "large": "https://example.com/large.jpg"
                },
                "bio": "Test bio",
                "location": "Test Location",
                "portfolio_url": null,
                "total_collections": 0,
                "total_likes": 0,
                "total_photos": 0
              }
            ],
            "cover_photo": {
              "id": "photo1",
              "created_at": "2023-01-01T00:00:00Z",
              "updated_at": "2023-01-01T00:00:00Z",
              "width": 1000,
              "height": 800,
              "color": "#000000",
              "blur_hash": "testhash",
              "likes": 10,
              "liked_by_user": false,
              "description": "Test photo",
              "user": {
                "id": "user1",
                "username": "testuser",
                "first_name": "Test",
                "last_name": "User",
                "name": "Test User",
                "profile_image": {
                  "small": "https://example.com/small.jpg",
                  "medium": "https://example.com/medium.jpg",
                  "large": "https://example.com/large.jpg"
                },
                "bio": "Test bio",
                "location": "Test Location",
                "portfolio_url": null,
                "total_collections": 0,
                "total_likes": 0,
                "total_photos": 0
              },
              "urls": {
                "raw": "https://example.com/raw.jpg",
                "full": "https://example.com/full.jpg",
                "regular": "https://example.com/regular.jpg",
                "small": "https://example.com/small.jpg",
                "thumb": "https://example.com/thumb.jpg"
              }
            },
            "preview_photos": []
          },
          {
            "id": "topic2",
            "slug": "test-topic-2",
            "title": "Test Topic 2",
            "description": "Test description 2",
            "published_at": "2023-01-02T00:00:00Z",
            "updated_at": "2023-01-02T00:00:00Z",
            "starts_at": null,
            "ends_at": null,
            "only_submissions_after": null,
            "visibility": "public",
            "featured": false,
            "total_photos": 20,
            "status": "open",
            "owners": [
              {
                "id": "user1",
                "username": "testuser",
                "first_name": "Test",
                "last_name": "User",
                "name": "Test User",
                "profile_image": {
                  "small": "https://example.com/small.jpg",
                  "medium": "https://example.com/medium.jpg",
                  "large": "https://example.com/large.jpg"
                },
                "bio": "Test bio",
                "location": "Test Location",
                "portfolio_url": null,
                "total_collections": 0,
                "total_likes": 0,
                "total_photos": 0
              }
            ],
            "cover_photo": {
              "id": "photo1",
              "created_at": "2023-01-01T00:00:00Z",
              "updated_at": "2023-01-01T00:00:00Z",
              "width": 1000,
              "height": 800,
              "color": "#000000",
              "blur_hash": "testhash",
              "likes": 10,
              "liked_by_user": false,
              "description": "Test photo",
              "user": {
                "id": "user1",
                "username": "testuser",
                "first_name": "Test",
                "last_name": "User",
                "name": "Test User",
                "profile_image": {
                  "small": "https://example.com/small.jpg",
                  "medium": "https://example.com/medium.jpg",
                  "large": "https://example.com/large.jpg"
                },
                "bio": "Test bio",
                "location": "Test Location",
                "portfolio_url": null,
                "total_collections": 0,
                "total_likes": 0,
                "total_photos": 0
              },
              "urls": {
                "raw": "https://example.com/raw.jpg",
                "full": "https://example.com/full.jpg",
                "regular": "https://example.com/regular.jpg",
                "small": "https://example.com/small.jpg",
                "thumb": "https://example.com/thumb.jpg"
              }
            },
            "preview_photos": []
          }
        ]
        """
        
        guard let data = jsonString.data(using: .utf8),
              let topics = try? JSONDecoder().decode([UnsplashTopic].self, from: data) else {
            return []
        }
        return topics
    }
    
    static func createMockTopic(title: String = "Test Topic") -> UnsplashTopic {
        let jsonString = """
        {
          "id": "topic1",
          "slug": "test-topic",
          "title": "\(title)",
          "description": "Test description",
          "published_at": "2023-01-01T00:00:00Z",
          "updated_at": "2023-01-01T00:00:00Z",
          "starts_at": null,
          "ends_at": null,
          "only_submissions_after": null,
          "visibility": "public",
          "featured": true,
          "total_photos": 10,
          "status": "open",
          "owners": [
            {
              "id": "user1",
              "username": "testuser",
              "first_name": "Test",
              "last_name": "User",
              "name": "Test User",
              "profile_image": {
                "small": "https://example.com/small.jpg",
                "medium": "https://example.com/medium.jpg",
                "large": "https://example.com/large.jpg"
              },
              "bio": "Test bio",
              "location": "Test Location",
              "portfolio_url": null,
              "total_collections": 0,
              "total_likes": 0,
              "total_photos": 0
            }
          ],
          "cover_photo": {
            "id": "photo1",
            "created_at": "2023-01-01T00:00:00Z",
            "updated_at": "2023-01-01T00:00:00Z",
            "width": 1000,
            "height": 800,
            "color": "#000000",
            "blur_hash": "testhash",
            "likes": 10,
            "liked_by_user": false,
            "description": "Test photo",
            "user": {
              "id": "user1",
              "username": "testuser",
              "first_name": "Test",
              "last_name": "User",
              "name": "Test User",
              "profile_image": {
                "small": "https://example.com/small.jpg",
                "medium": "https://example.com/medium.jpg",
                "large": "https://example.com/large.jpg"
              },
              "bio": "Test bio",
              "location": "Test Location",
              "portfolio_url": null,
              "total_collections": 0,
              "total_likes": 0,
              "total_photos": 0
            },
            "urls": {
              "raw": "https://example.com/raw.jpg",
              "full": "https://example.com/full.jpg",
              "regular": "https://example.com/regular.jpg",
              "small": "https://example.com/small.jpg",
              "thumb": "https://example.com/thumb.jpg"
            }
          },
          "preview_photos": []
        }
        """
        
        guard let data = jsonString.data(using: .utf8),
              let topic = try? JSONDecoder().decode(UnsplashTopic.self, from: data) else {
            fatalError("Failed to decode mock topic")
        }
        return topic
    }
    
    static func createMockPhotos() -> [UnsplashPhoto] {
        let jsonString = """
        [
          {
            "id": "photo1",
            "created_at": "2023-01-01T00:00:00Z",
            "updated_at": "2023-01-01T00:00:00Z",
            "width": 1000,
            "height": 800,
            "color": "#000000",
            "blur_hash": "testhash1",
            "likes": 10,
            "liked_by_user": false,
            "description": "Test photo 1",
            "user": {
              "id": "user1",
              "username": "testuser",
              "first_name": "Test",
              "last_name": "User",
              "name": "Test User",
              "profile_image": {
                "small": "https://example.com/small.jpg",
                "medium": "https://example.com/medium.jpg",
                "large": "https://example.com/large.jpg"
              },
              "bio": "Test bio",
              "location": "Test Location",
              "portfolio_url": null,
              "total_collections": 0,
              "total_likes": 0,
              "total_photos": 0
            },
            "urls": {
              "raw": "https://example.com/raw.jpg",
              "full": "https://example.com/full.jpg",
              "regular": "https://example.com/regular.jpg",
              "small": "https://example.com/small.jpg",
              "thumb": "https://example.com/thumb.jpg"
            }
          },
          {
            "id": "photo2",
            "created_at": "2023-01-02T00:00:00Z",
            "updated_at": "2023-01-02T00:00:00Z",
            "width": 1200,
            "height": 900,
            "color": "#FFFFFF",
            "blur_hash": "testhash2",
            "likes": 20,
            "liked_by_user": true,
            "description": "Test photo 2",
            "user": {
              "id": "user1",
              "username": "testuser",
              "first_name": "Test",
              "last_name": "User",
              "name": "Test User",
              "profile_image": {
                "small": "https://example.com/small.jpg",
                "medium": "https://example.com/medium.jpg",
                "large": "https://example.com/large.jpg"
              },
              "bio": "Test bio",
              "location": "Test Location",
              "portfolio_url": null,
              "total_collections": 0,
              "total_likes": 0,
              "total_photos": 0
            },
            "urls": {
              "raw": "https://example.com/raw.jpg",
              "full": "https://example.com/full.jpg",
              "regular": "https://example.com/regular.jpg",
              "small": "https://example.com/small.jpg",
              "thumb": "https://example.com/thumb.jpg"
            }
          }
        ]
        """
        
        guard let data = jsonString.data(using: .utf8),
              let photos = try? JSONDecoder().decode([UnsplashPhoto].self, from: data) else {
            return []
        }
        return photos
    }
}

