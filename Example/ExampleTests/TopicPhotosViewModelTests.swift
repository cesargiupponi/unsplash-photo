//
//  TopicPhotosViewModelTests.swift
//  ExampleTests
//
//  Created by Cesar Giupponi on 12/09/25.
//

import XCTest
@testable import Example
import UnsplashPhotoService

final class TopicPhotosViewModelTests: XCTestCase {
    
    var viewModel: TopicPhotosViewModel!
    var mockPhotoService: MockPhotoService!
    var mockTopic: UnsplashTopic!
    var delegate: MockTopicPhotosViewModelDelegate!
    
    override func setUp() {
        super.setUp()
        mockPhotoService = MockPhotoService()
        mockTopic = createMockTopic()
        viewModel = TopicPhotosViewModel(topic: mockTopic, photoService: mockPhotoService)
        delegate = MockTopicPhotosViewModelDelegate()
        viewModel.delegate = delegate
    }
    
    override func tearDown() {
        viewModel = nil
        mockPhotoService = nil
        mockTopic = nil
        delegate = nil
        super.tearDown()
    }
    
    func testInitialState() {
        // Given: ViewModel is initialized with a topic
        // When: No action is performed
        // Then: Initial state should be empty and topic title should match
        XCTAssertEqual(viewModel.numberOfPhotos, 0)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertTrue(viewModel.photos.isEmpty)
        XCTAssertEqual(viewModel.topicTitle, mockTopic.title)
    }
    
    func testLoadPhotosSuccess() {
        // Given: Mock service returns successful photos response
        let expectedPhotos = createMockPhotos()
        mockPhotoService.getTopicPhotosResult = .success(expectedPhotos)
        let expectation = XCTestExpectation(description: "Photos loaded")
        delegate.onDidLoadPhotos = {
            expectation.fulfill()
        }
        
        // When: Load photos is called
        viewModel.loadPhotos()
        
        // Then: Photos should be loaded and delegate notified
        wait(for: [expectation], timeout: 1.0)
        XCTAssertEqual(viewModel.numberOfPhotos, expectedPhotos.count)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertEqual(mockPhotoService.getTopicPhotosCallCount, 1)
        XCTAssertEqual(mockPhotoService.lastTopicID, mockTopic.id)
        XCTAssertTrue(delegate.didLoadPhotosCalled)
    }
    
    func testLoadPhotosFailure() {
        // Given: Mock service returns error
        let error = NSError(domain: "TestError", code: 500, userInfo: nil)
        mockPhotoService.getTopicPhotosResult = .failure(error)
        let expectation = XCTestExpectation(description: "Photos failed to load")
        delegate.onDidFailToLoadPhotos = {
            expectation.fulfill()
        }
        
        // When: Load photos is called
        viewModel.loadPhotos()
        
        // Then: Error should be handled and delegate notified
        wait(for: [expectation], timeout: 1.0)
        XCTAssertEqual(viewModel.numberOfPhotos, 0)
        XCTAssertTrue(viewModel.photos.isEmpty)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertTrue(delegate.didFailToLoadPhotosCalled)
    }
    
    func testLoadPhotosSetsLoadingState() {
        // Given: Mock service returns successful photos response
        let expectedPhotos = createMockPhotos()
        mockPhotoService.getTopicPhotosResult = .success(expectedPhotos)
        
        // When: Load photos is called
        viewModel.loadPhotos()
        
        // Then: Loading state should be true initially
        XCTAssertTrue(viewModel.isLoading)
        
        // When: Loading completes
        let expectation = XCTestExpectation(description: "Loading completed")
        delegate.onDidLoadPhotos = {
            expectation.fulfill()
        }
        wait(for: [expectation], timeout: 1.0)
        
        // Then: Loading state should be false
        XCTAssertFalse(viewModel.isLoading)
    }
    
    func testLoadPhotosPreventsDuplicateCalls() {
        // Given: Mock service returns successful photos response
        let expectedPhotos = createMockPhotos()
        mockPhotoService.getTopicPhotosResult = .success(expectedPhotos)
        
        // When: Load photos is called multiple times
        viewModel.loadPhotos()
        viewModel.loadPhotos()
        viewModel.loadPhotos()
        
        // Then: Service should only be called once
        let expectation = XCTestExpectation(description: "Photos loaded")
        delegate.onDidLoadPhotos = {
            expectation.fulfill()
        }
        wait(for: [expectation], timeout: 1.0)
        XCTAssertEqual(mockPhotoService.getTopicPhotosCallCount, 1)
    }
    
    func testPhotoAtIndex() {
        // Given: Photos are loaded
        let expectedPhotos = createMockPhotos()
        mockPhotoService.getTopicPhotosResult = .success(expectedPhotos)
        let expectation = XCTestExpectation(description: "Photos loaded")
        delegate.onDidLoadPhotos = {
            expectation.fulfill()
        }
        viewModel.loadPhotos()
        wait(for: [expectation], timeout: 1.0)
        
        // When: Accessing photo at valid index
        // Then: Correct photo should be returned
        XCTAssertEqual(viewModel.photo(at: 0)?.id, expectedPhotos[0].id)
        XCTAssertEqual(viewModel.photo(at: 1)?.id, expectedPhotos[1].id)
        
        // When: Accessing photo at invalid index
        // Then: Nil should be returned
        XCTAssertNil(viewModel.photo(at: -1))
        XCTAssertNil(viewModel.photo(at: expectedPhotos.count))
    }
    
    func testNumberOfPhotos() {
        // Given: No photos loaded
        XCTAssertEqual(viewModel.numberOfPhotos, 0)
        
        // Given: Mock service returns successful photos response
        let expectedPhotos = createMockPhotos()
        mockPhotoService.getTopicPhotosResult = .success(expectedPhotos)
        let expectation = XCTestExpectation(description: "Photos loaded")
        delegate.onDidLoadPhotos = {
            expectation.fulfill()
        }
        
        // When: Photos are loaded
        viewModel.loadPhotos()
        wait(for: [expectation], timeout: 1.0)
        
        // Then: Number of photos should match loaded photos count
        XCTAssertEqual(viewModel.numberOfPhotos, expectedPhotos.count)
    }
    
    func testTopicTitle() {
        // Given: ViewModel is initialized with a topic
        // When: Accessing topic title
        // Then: Topic title should match the topic's title
        XCTAssertEqual(viewModel.topicTitle, mockTopic.title)
        
        // Given: ViewModel is initialized with a different topic
        let newTopic = createMockTopic(title: "New Topic Title")
        let newViewModel = TopicPhotosViewModel(topic: newTopic, photoService: mockPhotoService)
        
        // When: Accessing topic title
        // Then: Topic title should match the new topic's title
        XCTAssertEqual(newViewModel.topicTitle, "New Topic Title")
    }
    
    private func createMockTopic(title: String = "Test Topic") -> UnsplashTopic {
        return TestDataHelpers.createMockTopic(title: title)
    }
    
    private func createMockPhotos() -> [UnsplashPhoto] {
        return TestDataHelpers.createMockPhotos()
    }
}

final class MockTopicPhotosViewModelDelegate: TopicPhotosViewModelDelegate {
    var didLoadPhotosCalled = false
    var didFailToLoadPhotosCalled = false
    var onDidLoadPhotos: (() -> Void)?
    var onDidFailToLoadPhotos: (() -> Void)?
    
    func didLoadPhotos() {
        didLoadPhotosCalled = true
        onDidLoadPhotos?()
    }
    
    func didFailToLoadPhotos() {
        didFailToLoadPhotosCalled = true
        onDidFailToLoadPhotos?()
    }
}

