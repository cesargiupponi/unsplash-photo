//
//  TopicPhotosViewController.swift
//  Example
//
//  Created by Cesar Giupponi on 12/09/25.
//

import UIKit
import UnsplashPhotoService

final class TopicPhotosViewController: UIViewController {
    
    weak var coordinator: TopicPhotosCoordinator?
    private let viewModel: TopicPhotosViewModel
    
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumInteritemSpacing = 8
        layout.minimumLineSpacing = 8
        layout.sectionInset = UIEdgeInsets(top: 8, left: 8, bottom: 8, right: 8)
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .white
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(PhotoCollectionViewCell.self, forCellWithReuseIdentifier: PhotoCollectionViewCell.identifier)
        return collectionView
    }()
    
    private lazy var emptyStateView: EmptyStateView = {
        let view = EmptyStateView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.isHidden = true
        view.configure(
            title: "No Photos",
            message: "There are no photos available for this topic.",
            imageName: "photo"
        )
        return view
    }()
    
    private lazy var loadingIndicatorView: LoadingIndicatorView = {
        let view = LoadingIndicatorView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    init(topic: UnsplashTopic) {
        self.viewModel = TopicPhotosViewModel(topic: topic)
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupViewModel()
        loadingIndicatorView.startAnimating()
        viewModel.loadPhotos()
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        title = viewModel.topicTitle
        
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
        let isEmpty = viewModel.numberOfPhotos == 0 && !viewModel.isLoading
        emptyStateView.isHidden = !isEmpty
        collectionView.isHidden = isEmpty
    }
    
    private func setupViewModel() {
        viewModel.delegate = self
    }
}

extension TopicPhotosViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.numberOfPhotos
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: PhotoCollectionViewCell.identifier, for: indexPath) as! PhotoCollectionViewCell
        
        if let photo = viewModel.photo(at: indexPath.item) {
            cell.configure(with: photo)
        }
        
        return cell
    }
}

extension TopicPhotosViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        collectionView.deselectItem(at: indexPath, animated: true)
        
        if let photo = viewModel.photo(at: indexPath.item) {
            coordinator?.showPhotoDetails(photoID: photo.id)
        }
    }
}

extension TopicPhotosViewController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let spacing: CGFloat = 8
        let insets: CGFloat = 16 // left + right
        let itemWidth = (collectionView.bounds.width - insets - spacing) / 2
        return CGSize(width: itemWidth, height: itemWidth * 1.2)
    }
}

extension TopicPhotosViewController: TopicPhotosViewModelDelegate {
    func didLoadPhotos() {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            self.loadingIndicatorView.stopAnimating()
            self.collectionView.reloadData()
            self.updateEmptyState()
        }
    }
    
    func didFailToLoadPhotos() {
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
