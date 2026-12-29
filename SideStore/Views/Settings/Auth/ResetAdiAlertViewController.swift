//
//  ResetAdiAlertViewController.swift
//  SideStore
//
//  Created by Magesh K on 11/9/26.
//  Copyright © 2026 SideStore. All rights reserved.
//

@preconcurrency import UIKit
import Foundation

class ResetAdiAlertViewController: UIViewController {
    let headersCheckboxButton = UIButton(type: .system)
    let identifierCheckboxButton = UIButton(type: .system)
    
    var isKeepHeadersChecked: Bool = true {
        didSet {
            updateButtonImage(headersCheckboxButton, isChecked: isKeepHeadersChecked)
        }
    }

    var isRotateIdentifierChecked: Bool = false {
        didSet {
            updateButtonImage(identifierCheckboxButton, isChecked: isRotateIdentifierChecked)
        }
    }
    
    private func updateButtonImage(_ button: UIButton, isChecked: Bool) {
        let configuration = UIImage.SymbolConfiguration(pointSize: 18, weight: .regular)
        let imageName = isChecked ? "checkmark.circle.fill" : "circle"
        let image = UIImage(systemName: imageName, withConfiguration: configuration)
        button.setImage(image, for: .normal)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        isKeepHeadersChecked = UserDefaults.standard.keepAnisetteHeadersAfterLogout
        isRotateIdentifierChecked = false
        updateButtonImage(identifierCheckboxButton, isChecked: false)
        
        headersCheckboxButton.tintColor = .systemBlue
        headersCheckboxButton.imageView?.contentMode = .scaleAspectFit
        headersCheckboxButton.setContentHuggingPriority(.required, for: .horizontal)
        headersCheckboxButton.setContentCompressionResistancePriority(.required, for: .horizontal)
        NSLayoutConstraint.activate([
            headersCheckboxButton.widthAnchor.constraint(equalToConstant: 24),
            headersCheckboxButton.heightAnchor.constraint(equalToConstant: 24)
        ])
        headersCheckboxButton.addTarget(self, action: #selector(toggleHeadersCheckbox), for: .touchUpInside)
        
        let headersLabel = UILabel()
        headersLabel.text = NSLocalizedString("Keep header customizations", comment: "")
        headersLabel.font = .systemFont(ofSize: 14)
        headersLabel.isUserInteractionEnabled = true
        let headersTap = UITapGestureRecognizer(target: self, action: #selector(toggleHeadersCheckbox))
        headersLabel.addGestureRecognizer(headersTap)
        
        identifierCheckboxButton.tintColor = .systemPurple
        identifierCheckboxButton.imageView?.contentMode = .scaleAspectFit
        identifierCheckboxButton.setContentHuggingPriority(.required, for: .horizontal)
        identifierCheckboxButton.setContentCompressionResistancePriority(.required, for: .horizontal)
        NSLayoutConstraint.activate([
            identifierCheckboxButton.widthAnchor.constraint(equalToConstant: 24),
            identifierCheckboxButton.heightAnchor.constraint(equalToConstant: 24)
        ])
        identifierCheckboxButton.addTarget(self, action: #selector(toggleIdentifierCheckbox), for: .touchUpInside)

        let headersStack = UIStackView(arrangedSubviews: [headersCheckboxButton, headersLabel])
        headersStack.axis = .horizontal
        headersStack.spacing = 8
        headersStack.alignment = .center
        headersStack.translatesAutoresizingMaskIntoConstraints = false

        let identifierLabel = UILabel()
        identifierLabel.text = NSLocalizedString("Also rotate device identifier", comment: "")
        identifierLabel.font = .systemFont(ofSize: 14)
        identifierLabel.isUserInteractionEnabled = true
        let identifierTap = UITapGestureRecognizer(target: self, action: #selector(toggleIdentifierCheckbox))
        identifierLabel.addGestureRecognizer(identifierTap)

        let identifierStack = UIStackView(arrangedSubviews: [identifierCheckboxButton, identifierLabel])
        identifierStack.axis = .horizontal
        identifierStack.spacing = 8
        identifierStack.alignment = .center
        identifierStack.translatesAutoresizingMaskIntoConstraints = false

        let stack = UIStackView(arrangedSubviews: [headersStack, identifierStack])
        stack.axis = .vertical
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.topAnchor, constant: 4),
            stack.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -4),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 8),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -8)
        ])

        self.preferredContentSize = CGSize(width: 270, height: 64)
    }
    
    @objc func toggleHeadersCheckbox() {
        isKeepHeadersChecked.toggle()
        UserDefaults.standard.keepAnisetteHeadersAfterLogout = isKeepHeadersChecked
    }

    @objc func toggleIdentifierCheckbox() {
        isRotateIdentifierChecked.toggle()
    }
}
