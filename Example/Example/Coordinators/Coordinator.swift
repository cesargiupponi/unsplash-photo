//
//  Coordinator.swift
//  Example
//
//  Created by Cesar Giupponi on 12/09/25.
//

import UIKit

protocol Coordinator: AnyObject {
    var navigationController: UINavigationController { get set }
    func start()
}

