//
//  ThirdViewController.swift
//  Less. 16. Gesture handler
//
//  Created by Виктория Дисбаланс on 22.02.26.
//

import UIKit

class ThirdViewController: UIViewController {
    
    // MARK: - Subviews
    private let circleView = UIView()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties()
        setupSubviews()
        setupInitialPosition()
        setupGestures()
    }
    
    // MARK: - Layout
    private func setupViewProperties() {
        view.backgroundColor = .black
    }
    
    private func setupSubviews() {
        circleView.backgroundColor = .clear
        circleView.layer.borderColor = UIColor.red.cgColor
        circleView.layer.borderWidth = 5
        circleView.layer.cornerRadius = 50
        circleView.clipsToBounds = true
        circleView.isUserInteractionEnabled = false
        
        view.addSubview(circleView)
    }
    
    private func setupInitialPosition() {
        circleView.bounds.size = CGSize(width: 100, height: 100)
        circleView.center = view.center
    }
    
    private func setupGestures() {
        let panGesture = UIPanGestureRecognizer(target: self, action: #selector(panHandler))
        view.addGestureRecognizer(panGesture)
    }
}
    

 // MARK: - Actions
    private extension ThirdViewController {
        @objc func panHandler(_ gesture: UIPanGestureRecognizer) {
            var newCenter = gesture.location(in: view)
           
            let radius = circleView.bounds.width / 2
                    
            newCenter.x = min(max(newCenter.x, radius), view.bounds.width - radius)
            newCenter.y = min(max(newCenter.y, radius), view.bounds.height - radius)
                    
            circleView.center = newCenter
    }
}
