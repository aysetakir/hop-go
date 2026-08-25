//
//  BaseViewController.swift
//  HopGo
//
//  Created by Ayşegül takır on 12.09.2025.
//

import UIKit

class BaseViewController: UIViewController {
    
    let redTopView = UIView()
    let contentView = UIView()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupRedTopArea()
    }
    
    private func setupRedTopArea(){
        view.addSubview(redTopView)
        view.addSubview(contentView)
        
        redTopView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        redTopView.backgroundColor = .systemRed
        view.backgroundColor = .systemBackground
        
        NSLayoutConstraint.activate([
            redTopView.topAnchor.constraint(equalTo: view.topAnchor),
            redTopView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            redTopView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            redTopView.heightAnchor.constraint(equalToConstant: 150),
            
            contentView.topAnchor.constraint(equalTo: redTopView.bottomAnchor),
            contentView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
}
