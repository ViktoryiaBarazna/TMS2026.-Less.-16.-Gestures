//
//  ViewController 2.swift
//  Less. 16. Gesture handler
//
//  Created by Виктория Дисбаланс on 21.02.26.
//


import UIKit

class SecondViewController: UIViewController {
    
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
        let directions: [UISwipeGestureRecognizer.Direction] = [.up, .down, .left, .right]
        for direction in directions {
            let swipe = UISwipeGestureRecognizer(target: self, action: #selector(swipeHandler))
            swipe.direction = direction
            view.addGestureRecognizer(swipe)
        }
    }
}
    

 // MARK: - Actions
    private extension SecondViewController {
     @objc func swipeHandler(_ gesture: UISwipeGestureRecognizer) {
        var newCenter = circleView.center
        
        switch gesture.direction {
        case .up:
            newCenter.y -= 100
        case .down:
            newCenter.y += 100
        case .left:
            newCenter.x -= 100
        case .right:
            newCenter.x += 100
        default: break
        }
        
        let radius = circleView.bounds.width / 2
        newCenter.x = min(max(newCenter.x, radius), view.bounds.width - radius)
        newCenter.y = min(max(newCenter.y, radius), view.bounds.height - radius)
        
        UIView.animate(withDuration: 0.2) {
            self.circleView.center = newCenter
        }
    }
}
