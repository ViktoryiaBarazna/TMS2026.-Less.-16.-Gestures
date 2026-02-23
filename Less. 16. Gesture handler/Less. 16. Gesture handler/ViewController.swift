//
//  ViewController.swift
//  Less. 16. Gesture handler
//
//  Created by Виктория Дисбаланс on 21.02.26.
//

import UIKit


class ViewController: UIViewController {
    
    // MARK: - Subviews
    private let circleView = UIView()
    
    // MARK: - Lyfecycles
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties()
        setupSubviews()
        setupConstraints()
        setupGestures()
    }
    
    // MARK: - Layout
    private func setupViewProperties() {
        view.backgroundColor = .black
    }
    
    private func setupSubviews() {
        circleView.translatesAutoresizingMaskIntoConstraints = false
        circleView.backgroundColor = .clear
        circleView.layer.borderColor = UIColor.red.cgColor
        circleView.layer.borderWidth = 5
        circleView.layer.cornerRadius = 50
        circleView.clipsToBounds = true
        circleView.isHidden = true
        
        view.addSubview(circleView)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            circleView.widthAnchor.constraint(equalToConstant: 100),
            circleView.heightAnchor.constraint(equalToConstant: 100)
        ])
    }

    private func setupGestures() {
        let singleTap = UITapGestureRecognizer(target: self, action: #selector(singleTap))
        singleTap.numberOfTapsRequired = 1
        view.addGestureRecognizer(singleTap)
    }
}


// MARK: - Actions
private extension ViewController {
    @objc func singleTap(_ gesture: UITapGestureRecognizer) {
            let location = gesture.location(in: view)
            
            if !circleView.isHidden && circleView.frame.contains(location) {
                circleView.isHidden = true
            } else {
                circleView.center = location
                circleView.isHidden = false
        }
    }
}
