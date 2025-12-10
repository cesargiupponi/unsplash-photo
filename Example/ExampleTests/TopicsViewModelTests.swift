//
//  TopicsViewModelTests.swift
//  ExampleTests
//
//  Created by Cesar Giupponi on 12/09/25.
//

import XCTest
@testable import Example
import UnsplashPhotoService

final class TopicsViewModelTests: XCTestCase {
    
    var viewModel: TopicsViewModel!
    var mockPhotoService: MockPhotoService!
    var delegate: MockTopicsViewModelDelegate!
    
    override func setUp() {
        super.setUp()
        mockPhotoService = MockPhotoService()
        viewModel = TopicsViewModel(photoService: mockPhotoService)
        delegate = MockTopicsViewModelDelegate()
        viewModel.delegate = delegate
    }
    
    override func tearDown() {
        viewModel = nil
        mockPhotoService = nil
        delegate = nil
        super.tearDown()
    }
    
    func testInitialState() {
        // Given: ViewModel is initialized
        // When: No action is performed
        // Then: Initial state should be empty
        XCTAssertEqual(viewModel.numberOfTopics, 0)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertTrue(viewModel.topics.isEmpty)
    }
    
    func testLoadTopicsSuccess() {
        // Given: Mock service returns successful topics response
        let expectedTopics = createMockTopics()
        mockPhotoService.getTopicsResult = .success(expectedTopics)
        let expectation = XCTestExpectation(description: "Topics loaded")
        delegate.onDidLoadTopics = {
            expectation.fulfill()
        }
        
        // When: Load topics is called
        viewModel.loadTopics()
        
        // Then: Topics should be loaded and delegate notified
        wait(for: [expectation], timeout: 1.0)
        XCTAssertEqual(viewModel.numberOfTopics, expectedTopics.count)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertEqual(mockPhotoService.getTopicsCallCount, 1)
        XCTAssertTrue(delegate.didLoadTopicsCalled)
    }
    
    func testLoadTopicsFailure() {
        // Given: Mock service returns error
        let error = NSError(domain: "TestError", code: 500, userInfo: nil)
        mockPhotoService.getTopicsResult = .failure(error)
        let expectation = XCTestExpectation(description: "Topics failed to load")
        delegate.onDidFailToLoadTopics = {
            expectation.fulfill()
        }
        
        // When: Load topics is called
        viewModel.loadTopics()
        
        // Then: Error should be handled and delegate notified
        wait(for: [expectation], timeout: 1.0)
        XCTAssertEqual(viewModel.numberOfTopics, 0)
        XCTAssertTrue(viewModel.topics.isEmpty)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertTrue(delegate.didFailToLoadTopicsCalled)
    }
    
    func testLoadTopicsSetsLoadingState() {
        // Given: Mock service returns successful topics response
        let expectedTopics = createMockTopics()
        mockPhotoService.getTopicsResult = .success(expectedTopics)
        
        // When: Load topics is called
        viewModel.loadTopics()
        
        // Then: Loading state should be true initially
        XCTAssertTrue(viewModel.isLoading)
        
        // When: Loading completes
        let expectation = XCTestExpectation(description: "Loading completed")
        delegate.onDidLoadTopics = {
            expectation.fulfill()
        }
        wait(for: [expectation], timeout: 1.0)
        
        // Then: Loading state should be false
        XCTAssertFalse(viewModel.isLoading)
    }
    
    func testLoadTopicsPreventsDuplicateCalls() {
        // Given: Mock service returns successful topics response
        let expectedTopics = createMockTopics()
        mockPhotoService.getTopicsResult = .success(expectedTopics)
        
        // When: Load topics is called multiple times
        viewModel.loadTopics()
        viewModel.loadTopics()
        viewModel.loadTopics()
        
        // Then: Service should only be called once
        let expectation = XCTestExpectation(description: "Topics loaded")
        delegate.onDidLoadTopics = {
            expectation.fulfill()
        }
        wait(for: [expectation], timeout: 1.0)
        XCTAssertEqual(mockPhotoService.getTopicsCallCount, 1)
    }
    
    func testTopicAtIndex() {
        // Given: Topics are loaded
        let expectedTopics = createMockTopics()
        mockPhotoService.getTopicsResult = .success(expectedTopics)
        let expectation = XCTestExpectation(description: "Topics loaded")
        delegate.onDidLoadTopics = {
            expectation.fulfill()
        }
        viewModel.loadTopics()
        wait(for: [expectation], timeout: 1.0)
        
        // When: Accessing topic at valid index
        // Then: Correct topic should be returned
        XCTAssertEqual(viewModel.topic(at: 0)?.id, expectedTopics[0].id)
        XCTAssertEqual(viewModel.topic(at: 1)?.id, expectedTopics[1].id)
        
        // When: Accessing topic at invalid index
        // Then: Nil should be returned
        XCTAssertNil(viewModel.topic(at: -1))
        XCTAssertNil(viewModel.topic(at: expectedTopics.count))
    }
    
    func testNumberOfTopics() {
        // Given: No topics loaded
        XCTAssertEqual(viewModel.numberOfTopics, 0)
        
        // Given: Mock service returns successful topics response
        let expectedTopics = createMockTopics()
        mockPhotoService.getTopicsResult = .success(expectedTopics)
        let expectation = XCTestExpectation(description: "Topics loaded")
        delegate.onDidLoadTopics = {
            expectation.fulfill()
        }
        
        // When: Topics are loaded
        viewModel.loadTopics()
        wait(for: [expectation], timeout: 1.0)
        
        // Then: Number of topics should match loaded topics count
        XCTAssertEqual(viewModel.numberOfTopics, expectedTopics.count)
    }
    
    private func createMockTopics() -> [UnsplashTopic] {
        return TestDataHelpers.createMockTopics()
    }
}

final class MockTopicsViewModelDelegate: TopicsViewModelDelegate {
    var didLoadTopicsCalled = false
    var didFailToLoadTopicsCalled = false
    var onDidLoadTopics: (() -> Void)?
    var onDidFailToLoadTopics: (() -> Void)?
    
    func didLoadTopics() {
        didLoadTopicsCalled = true
        onDidLoadTopics?()
    }
    
    func didFailToLoadTopics() {
        didFailToLoadTopicsCalled = true
        onDidFailToLoadTopics?()
    }
}

