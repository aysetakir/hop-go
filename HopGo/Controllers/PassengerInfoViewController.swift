//
//  PassengerInfoViewController.swift
//  HopGo
//
//  Created by Ayşegül takır on 14 .09.2025.
//

import UIKit


class PassengerInfoViewController: BaseViewController {
    
    private var selectedBus: Bus
    private var selectedSeats: [Seat]
    private var fromCity: String
    private var toCity: String
    private var travelDate: String
    private var passengerInfos: [PassengerInfo] = []
    
    private let scrollView = UIScrollView()
    private let containerView = UIView()
    
    private let closeButton = UIButton(type: .system)
    private let titleLabel = UILabel()
    
    private let headerView = UIView()
    private let headerTitleLabel = UILabel()
    private let headerSubtitleLabel = UILabel()
    
    private let passengerFormsStackView = UIStackView()
    
    private let backButton = UIButton(type: .system)
    private let continueButton = UIButton(type: .system)
    
    init(selectedBus: Bus, selectedSeats: [Seat], fromCity: String, toCity: String, travelDate: String) {
        self.selectedBus = selectedBus
        self.selectedSeats = selectedSeats
        self.fromCity = fromCity
        self.toCity = toCity
        self.travelDate = travelDate
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        setupStyling()
        createPassengerForms()
        setupKeyboardHandling()
    }
    
    private func setupUI() {
        redTopView.addSubview(closeButton)
        redTopView.addSubview(titleLabel)
        
        contentView.addSubview(scrollView)
        scrollView.addSubview(containerView)
        
        containerView.addSubview(headerView)
        containerView.addSubview(passengerFormsStackView)
        containerView.addSubview(backButton)
        containerView.addSubview(continueButton)
        
        headerView.addSubview(headerTitleLabel)
        headerView.addSubview(headerSubtitleLabel)
        
        [scrollView, containerView, headerView, headerTitleLabel, headerSubtitleLabel,
         passengerFormsStackView, closeButton, titleLabel, backButton, continueButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            closeButton.leadingAnchor.constraint(equalTo: redTopView.leadingAnchor, constant: 16),
            closeButton.centerYAnchor.constraint(equalTo: redTopView.safeAreaLayoutGuide.centerYAnchor),
            closeButton.widthAnchor.constraint(equalToConstant: 30),
            closeButton.heightAnchor.constraint(equalToConstant: 30),
            
            titleLabel.centerXAnchor.constraint(equalTo: redTopView.centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: redTopView.safeAreaLayoutGuide.centerYAnchor),
            
            scrollView.topAnchor.constraint(equalTo: contentView.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            containerView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            containerView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            containerView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            headerView.topAnchor.constraint(equalTo: containerView.safeAreaLayoutGuide.topAnchor, constant: 20),
            headerView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            headerView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            
            headerTitleLabel.topAnchor.constraint(equalTo: headerView.topAnchor, constant: 20),
            headerTitleLabel.leadingAnchor.constraint(equalTo: headerView.leadingAnchor, constant: 16),
            headerTitleLabel.trailingAnchor.constraint(equalTo: headerView.trailingAnchor, constant: -16),
            
            headerSubtitleLabel.topAnchor.constraint(equalTo: headerTitleLabel.bottomAnchor, constant: 8),
            headerSubtitleLabel.leadingAnchor.constraint(equalTo: headerView.leadingAnchor, constant: 16),
            headerSubtitleLabel.trailingAnchor.constraint(equalTo: headerView.trailingAnchor, constant: -16),
            headerSubtitleLabel.bottomAnchor.constraint(equalTo: headerView.bottomAnchor, constant: -20),
            
            passengerFormsStackView.topAnchor.constraint(equalTo: headerView.bottomAnchor, constant: 20),
            passengerFormsStackView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            passengerFormsStackView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            
            backButton.topAnchor.constraint(equalTo: passengerFormsStackView.bottomAnchor, constant: 30),
            backButton.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            backButton.widthAnchor.constraint(equalTo: containerView.widthAnchor, multiplier: 0.4),
            backButton.heightAnchor.constraint(equalToConstant: 50),
            
            continueButton.topAnchor.constraint(equalTo: passengerFormsStackView.bottomAnchor, constant: 30),
            continueButton.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            continueButton.widthAnchor.constraint(equalTo: containerView.widthAnchor, multiplier: 0.5),
            continueButton.heightAnchor.constraint(equalToConstant: 50),
            continueButton.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -30)
        ])
    }
    
    private func setupStyling() {
        contentView.backgroundColor = .systemGray6
        
        titleLabel.text = "Yolcu Bilgileri"
        titleLabel.textColor = .white
        titleLabel.font = UIFont.boldSystemFont(ofSize: 18)
        
        closeButton.setTitle("✕", for: .normal)
        closeButton.setTitleColor(.white, for: .normal)
        closeButton.titleLabel?.font = UIFont.systemFont(ofSize: 18)
        closeButton.addTarget(self, action: #selector(closeButtonTapped), for: .touchUpInside)
        
        headerView.backgroundColor = .white
        headerView.layer.cornerRadius = 12
        headerView.layer.shadowColor = UIColor.black.cgColor
        headerView.layer.shadowOffset = CGSize(width: 0, height: 2)
        headerView.layer.shadowRadius = 4
        headerView.layer.shadowOpacity = 0.1
        
        headerTitleLabel.text = "Yolcu Bilgileri"
        headerTitleLabel.font = UIFont.boldSystemFont(ofSize: 18)
        headerTitleLabel.textColor = .systemRed
        
        let seatNumbers = selectedSeats.map { $0.number }.joined(separator: ", ")
        headerSubtitleLabel.text = "Seçilen koltuklar (\(seatNumbers)) için yolcu bilgilerini doldurun"
        headerSubtitleLabel.font = UIFont.systemFont(ofSize: 14)
        headerSubtitleLabel.textColor = .systemGray
        headerSubtitleLabel.numberOfLines = 0
        
        passengerFormsStackView.axis = .vertical
        passengerFormsStackView.spacing = 16
        passengerFormsStackView.distribution = .fill
        
        backButton.setTitle("Geri", for: .normal)
        backButton.setTitleColor(.systemRed, for: .normal)
        backButton.backgroundColor = .white
        backButton.layer.cornerRadius = 25
        backButton.layer.borderWidth = 2
        backButton.layer.borderColor = UIColor.systemRed.cgColor
        backButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        
        continueButton.setTitle("Devam Et", for: .normal)
        continueButton.setTitleColor(.white, for: .normal)
        continueButton.backgroundColor = .systemRed
        continueButton.layer.cornerRadius = 25
        continueButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        continueButton.addTarget(self, action: #selector(continueButtonTapped), for: .touchUpInside)
    }
    
    private func createPassengerForms() {
        for (index, seat) in selectedSeats.enumerated() {
            let passengerFormView = createPassengerFormView(for: seat, index: index)
            passengerFormsStackView.addArrangedSubview(passengerFormView)
        }
    }
    
    private func createPassengerFormView(for seat: Seat, index: Int) -> UIView {
        let formView = UIView()
        formView.backgroundColor = .white
        formView.layer.cornerRadius = 12
        formView.layer.shadowColor = UIColor.black.cgColor
        formView.layer.shadowOffset = CGSize(width: 0, height: 2)
        formView.layer.shadowRadius = 4
        formView.layer.shadowOpacity = 0.1
        
        let titleLabel = UILabel()
        titleLabel.text = "Koltuk \(seat.number) - Yolcu \(index + 1)"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 16)
        titleLabel.textColor = .systemRed
        
        let firstNameTextField = createTextField(placeholder: "Ad")
        firstNameTextField.tag = 1000 + (index * 10) + 1
        
        let lastNameTextField = createTextField(placeholder: "Soyad")
        lastNameTextField.tag = 1000 + (index * 10) + 2
        
        let tcTextField = createTextField(placeholder: "TC Kimlik No")
        tcTextField.keyboardType = .numberPad
        tcTextField.tag = 1000 + (index * 10) + 3
        
        let phoneTextField = createTextField(placeholder: "Telefon Numarası")
        phoneTextField.keyboardType = .phonePad
        phoneTextField.tag = 1000 + (index * 10) + 4
        
        let emailTextField = createTextField(placeholder: "E-mail")
        emailTextField.keyboardType = .emailAddress
        emailTextField.tag = 1000 + (index * 10) + 5
        
        let stackView = UIStackView(arrangedSubviews: [
            titleLabel, firstNameTextField, lastNameTextField, tcTextField, phoneTextField, emailTextField
        ])
        stackView.axis = .vertical
        stackView.spacing = 12
        stackView.distribution = .fill
        
        formView.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: formView.topAnchor, constant: 16),
            stackView.leadingAnchor.constraint(equalTo: formView.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: formView.trailingAnchor, constant: -16),
            stackView.bottomAnchor.constraint(equalTo: formView.bottomAnchor, constant: -16),
            formView.heightAnchor.constraint(greaterThanOrEqualToConstant: 280)
        ])
        
        return formView
    }
    
    private func createTextField(placeholder: String) -> UITextField {
        let textField = UITextField()
        textField.placeholder = placeholder
        textField.borderStyle = .none
        textField.backgroundColor = .systemGray6
        textField.layer.cornerRadius = 8
        textField.font = UIFont.systemFont(ofSize: 16)
        textField.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 0))
        textField.leftViewMode = .always
        textField.heightAnchor.constraint(equalToConstant: 44).isActive = true
        return textField
    }
    
    private func setupKeyboardHandling() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillShow),
            name: UIResponder.keyboardWillShowNotification,
            object: nil
        )
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillHide),
            name: UIResponder.keyboardWillHideNotification,
            object: nil
        )
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        view.addGestureRecognizer(tapGesture)
    }
    
    @objc private func keyboardWillShow(notification: NSNotification) {
        guard let keyboardSize = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue else {
            return
        }
        
        let contentInsets = UIEdgeInsets(top: 0, left: 0, bottom: keyboardSize.height, right: 0)
        scrollView.contentInset = contentInsets
        scrollView.scrollIndicatorInsets = contentInsets
    }
    
    @objc private func keyboardWillHide(notification: NSNotification) {
        scrollView.contentInset = .zero
        scrollView.scrollIndicatorInsets = .zero
    }
    
    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }
    
    private func validateAndCollectPassengerInfo() -> Bool {
        passengerInfos.removeAll()
        
        for (index, seat) in selectedSeats.enumerated() {
            let baseTag = 1000 + (index * 10)
            
            guard let firstNameField = view.viewWithTag(baseTag + 1) as? UITextField,
                  let lastNameField = view.viewWithTag(baseTag + 2) as? UITextField,
                  let tcField = view.viewWithTag(baseTag + 3) as? UITextField,
                  let phoneField = view.viewWithTag(baseTag + 4) as? UITextField,
                  let emailField = view.viewWithTag(baseTag + 5) as? UITextField else {
                return false
            }
            
            guard let firstName = firstNameField.text, !firstName.isEmpty,
                  let lastName = lastNameField.text, !lastName.isEmpty,
                  let tcNumber = tcField.text, !tcNumber.isEmpty,
                  let phoneNumber = phoneField.text, !phoneNumber.isEmpty,
                  let email = emailField.text, !email.isEmpty else {
                
                let alert = UIAlertController(
                    title: "Eksik Bilgi",
                    message: "Koltuk \(seat.number) için tüm alanları doldurun",
                    preferredStyle: .alert
                )
                alert.addAction(UIAlertAction(title: "Tamam", style: .default))
                present(alert, animated: true)
                return false
            }
            
            // TC kimlik doğrulaması
            if tcNumber.count != 11 || !tcNumber.allSatisfy({ $0.isNumber }) {
                let alert = UIAlertController(
                    title: "Geçersiz TC Kimlik",
                    message: "Koltuk \(seat.number) için geçerli bir TC Kimlik numarası girin",
                    preferredStyle: .alert
                )
                alert.addAction(UIAlertAction(title: "Tamam", style: .default))
                present(alert, animated: true)
                return false
            }
            
            // E-mail doğrulaması
            if !email.contains("@") || !email.contains(".") {
                let alert = UIAlertController(
                    title: "Geçersiz E-mail",
                    message: "Koltuk \(seat.number) için geçerli bir e-mail adresi girin",
                    preferredStyle: .alert
                )
                alert.addAction(UIAlertAction(title: "Tamam", style: .default))
                present(alert, animated: true)
                return false
            }
            
            let passengerInfo = PassengerInfo(
                firstName: firstName,
                lastName: lastName,
                tcNumber: tcNumber,
                phoneNumber: phoneNumber,
                email: email,
                seatNumber: seat.number
            )
            
            passengerInfos.append(passengerInfo)
        }
        
        return true
    }
    
    @objc private func closeButtonTapped() {
        dismiss(animated: true)
    }
    
    @objc private func backButtonTapped() {
        dismiss(animated: true)
    }
    
    @objc private func continueButtonTapped() {
        guard validateAndCollectPassengerInfo() else {
            return
        }
        
        let ticketSummaryVC = TicketSummaryViewController(
            selectedBus: selectedBus,
            selectedSeats: selectedSeats,
            passengerInfos: passengerInfos,
            fromCity: fromCity,
            toCity: toCity,
            travelDate: travelDate
        )
        ticketSummaryVC.modalPresentationStyle = UIModalPresentationStyle.fullScreen
        present(ticketSummaryVC, animated: true)
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
}
