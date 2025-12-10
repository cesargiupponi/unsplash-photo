//
//  TopicsViewController.swift
//  Example
//
//  Created by Cesar Giupponi on 12/09/25.
//

import UIKit
import UnsplashPhotoService

final class TopicsViewController: UIViewController {
    
    private let viewModel = TopicsViewModel()
    weak var coordinator: TopicsCoordinator?
    
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumInteritemSpacing = 16
        layout.minimumLineSpacing = 16
        layout.sectionInset = UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .white
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(TopicCollectionViewCell.self, forCellWithReuseIdentifier: TopicCollectionViewCell.identifier)
        return collectionView
    }()
    
    private lazy var emptyStateView: EmptyStateView = {
        let view = EmptyStateView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.isHidden = true
        view.configure(
            title: "No Topics",
            message: "There are no topics available at the moment.",
            imageName: "photo.on.rectangle"
        )
        return view
    }()

    private lazy var loadingIndicatorView: LoadingIndicatorView = {
        let view = LoadingIndicatorView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupViewModel()
        loadingIndicatorView.startAnimating()
        viewModel.loadTopics()
    }
    
    deinit {
        loadingIndicatorView.stopAnimating()
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        title = "Topics"
        
        view.addSubview(collectionView)
        view.addSubview(emptyStateView)
        view.addSubview(loadingIndicatorView)
        view.bringSubviewToFront(loadingIndicatorView)
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            emptyStateView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            emptyStateView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            emptyStateView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            emptyStateView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            loadingIndicatorView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loadingIndicatorView.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
    
    private func updateEmptyState() {
        let isEmpty = viewModel.numberOfTopics == 0 && !viewModel.isLoading
        emptyStateView.isHidden = !isEmpty
        collectionView.isHidden = isEmpty
    }
    
    private func setupViewModel() {
        viewModel.delegate = self
    }
    
    private func navigateToTopicPhotos(topic: UnsplashTopic) {
        coordinator?.showTopicPhotos(topic: topic)
    }
}

extension TopicsViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.numberOfTopics
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: TopicCollectionViewCell.identifier, for: indexPath) as! TopicCollectionViewCell
        
        if let topic = viewModel.topic(at: indexPath.item) {
            cell.configure(with: topic)
        }
        
        return cell
    }
}

extension TopicsViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        collectionView.deselectItem(at: indexPath, animated: true)
        
        if let topic = viewModel.topic(at: indexPath.item) {
            navigateToTopicPhotos(topic: topic)
        }
    }
}

extension TopicsViewController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let spacing: CGFloat = 16
        let insets: CGFloat = 32 // left + right
        let itemWidth = (collectionView.bounds.width - insets - spacing) / 2
        return CGSize(width: itemWidth, height: itemWidth * 0.75)
    }
}

extension TopicsViewController: TopicsViewModelDelegate {
    func didLoadTopics() {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            self.loadingIndicatorView.stopAnimating()
            self.collectionView.reloadData()
            self.updateEmptyState()
        }
    }
    
    func didFailToLoadTopics() {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            self.loadingIndicatorView.stopAnimating()
            self.updateEmptyState()
        }
    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        collectionView.collectionViewLayout.invalidateLayout()
    }
}
