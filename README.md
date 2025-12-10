# Unsplash Photo iOS App

An iOS application built with Swift and UIKit that allows content/blog writers to browse high-quality photos by topic using the Unsplash API.

## Features

### ✅ Implemented

**Feature 1: Display Topics**
- Grid layout showing all available topics
- Topic cover photo and title
- Loading indicators and empty states

**Feature 2: Display Topic Photos**
- Navigate to photos when a topic is selected
- Grid layout displaying photos for the selected topic
- Loading indicators and empty states

**Architecture & UX**
- MVVM + Coordinator pattern
- Dependency injection for PhotoService
- Error handling with user-friendly messages
- Loading indicators at view and cell levels
- Empty state views
- Lazy initialization of UI elements

**Testing**
- Unit tests for ViewModels
- Mock PhotoService for isolated testing
- Test coverage for loading states, error handling, and data access

### 🔄 Proposed

**Feature 3: Photo Details** - See [PROPOSAL.md](./PROPOSAL.md) for details

## Architecture

**MVVM + Coordinator Pattern**
- **Models**: `UnsplashTopic`, `UnsplashPhoto`, `UnsplashUser`
- **ViewModels**: `TopicsViewModel`, `TopicPhotosViewModel` (with dependency injection)
- **ViewControllers**: `TopicsViewController`, `TopicPhotosViewController`
- **Coordinators**: `AppCoordinator`, `TopicsCoordinator`, `TopicPhotosCoordinator`
- **Views**: `EmptyStateView`, `LoadingIndicatorView`

**Key Components**
- `PhotoService`: Handles Unsplash API calls (injected into ViewModels)
- Delegate pattern for ViewModel-to-View communication
- Coordinator pattern for navigation decoupling

## Project Structure

```
Example/
├── Example/
│   ├── Coordinators/
│   ├── ViewControllers/
│   ├── ViewModels/
│   ├── Views/
│   └── Extensions/
├── ExampleTests/
│   ├── TopicsViewModelTests.swift
│   └── TopicPhotosViewModelTests.swift
└── UnsplashPhotoService/
    └── Classes/
```

## Requirements

- iOS 12.0+
- Xcode 12.0+
- Swift 5.0+

## API Configuration

API key is configured in `PhotoService.swift`.

## Future Enhancements

- Feature 3: Photo Details
- Pagination
- Image caching
- Pull-to-refresh
- Search functionality

For detailed implementation proposal, see [PROPOSAL.md](./PROPOSAL.md).
