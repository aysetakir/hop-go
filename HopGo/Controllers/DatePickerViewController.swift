//
//  DatePickerViewConroller.swift
//  HopGo
//
//  Created by Ayşegül takır on 12.09.2025.
//
 
import UIKit
import Foundation

protocol DatePickerDelegate: AnyObject {
    func didSelectDate(_ date: Date)
}

class DatePickerViewController: UIViewController {
    
    weak var delegate: DatePickerDelegate?
    
    private let containerView = UIView()
    private let titleLabel = UILabel()
    private let datePicker = UIDatePicker()
    private let buttonStackView = UIStackView()
    private let cancelButton = UIButton(type: .system)
    private let confirmButton = UIButton(type: .system)
    private let quickSelectStackView = UIStackView()
    private let todayButton = UIButton(type: .system)
    private let tomorrowButton = UIButton(type: .system)
    private let dayAfterButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        setupStyling()
        setupActions()
    }
    
    private func setupUI() {
        view.addSubview(containerView)
        containerView.addSubview(titleLabel)
        containerView.addSubview(quickSelectStackView)
        containerView.addSubview(datePicker)
        containerView.addSubview(buttonStackView)
        
        quickSelectStackView.addArrangedSubview(todayButton)
        quickSelectStackView.addArrangedSubview(tomorrowButton)
        quickSelectStackView.addArrangedSubview(dayAfterButton)
        
        buttonStackView.addArrangedSubview(cancelButton)
        buttonStackView.addArrangedSubview(confirmButton)
        
        [containerView, titleLabel, quickSelectStackView, datePicker, buttonStackView,
         todayButton, tomorrowButton, dayAfterButton, cancelButton, confirmButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            containerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            containerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            containerView.bottomAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            
            titleLabel.topAnchor.constraint(equalTo: containerView.topAnchor),
            titleLabel.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
            
            quickSelectStackView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 20),
            quickSelectStackView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            quickSelectStackView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            quickSelectStackView.heightAnchor.constraint(equalToConstant: 40),
            
            datePicker.topAnchor.constraint(equalTo: quickSelectStackView.bottomAnchor, constant: 20),
            datePicker.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
            
            buttonStackView.topAnchor.constraint(equalTo: datePicker.bottomAnchor, constant: 30),
            buttonStackView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            buttonStackView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            buttonStackView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),
            buttonStackView.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    private func setupStyling() {
        view.backgroundColor = .systemBackground
        
        containerView.backgroundColor = .systemBackground
        containerView.layer.cornerRadius = 16
        
        titleLabel.text = "Seyahat Tarihi Seçin"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 20)
        titleLabel.textColor = .label
        titleLabel.textAlignment = .center
        
        quickSelectStackView.axis = .horizontal
        quickSelectStackView.distribution = .fillEqually
        quickSelectStackView.spacing = 12
        
        setupQuickButton(todayButton, title: "Bugün", date: Date())
        setupQuickButton(tomorrowButton, title: "Yarın", date: Calendar.current.date(byAdding: .day, value: 1, to: Date()) ?? Date())
        setupQuickButton(dayAfterButton, title: "Yarından Sonra", date: Calendar.current.date(byAdding: .day, value: 2, to: Date()) ?? Date())
        
        datePicker.datePickerMode = .date
        datePicker.preferredDatePickerStyle = .compact
        datePicker.locale = Locale(identifier: "tr_TR")
        datePicker.minimumDate = Date()
        
        let calendar = Calendar.current
        datePicker.maximumDate = calendar.date(byAdding: .year, value: 1, to: Date())
        
        buttonStackView.axis = .horizontal
        buttonStackView.distribution = .fillEqually
        buttonStackView.spacing = 16
        
        cancelButton.setTitle("İptal", for: .normal)
        cancelButton.setTitleColor(.systemRed, for: .normal)
        cancelButton.backgroundColor = .clear
        cancelButton.layer.cornerRadius = 25
        cancelButton.layer.borderWidth = 1
        cancelButton.layer.borderColor = UIColor.systemRed.cgColor
        cancelButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        
        confirmButton.setTitle("Tarih Seç", for: .normal)
        confirmButton.setTitleColor(.white, for: .normal)
        confirmButton.backgroundColor = .systemRed
        confirmButton.layer.cornerRadius = 25
        confirmButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        confirmButton.layer.shadowColor = UIColor.systemRed.cgColor
        confirmButton.layer.shadowOffset = CGSize(width: 0, height: 4)
        confirmButton.layer.shadowRadius = 8
        confirmButton.layer.shadowOpacity = 0.3
    }
    
    private func setupQuickButton(_ button: UIButton, title: String, date: Date) {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "tr_TR")
        formatter.dateFormat = "dd MMM"
        let dateString = formatter.string(from: date)
        
        button.setTitle("\(title)\n\(dateString)", for: .normal)
        button.setTitleColor(.systemBlue, for: .normal)
        button.setTitleColor(.white, for: .selected)
        button.backgroundColor = .systemGray6
        button.layer.cornerRadius = 8
        button.titleLabel?.numberOfLines = 2
        button.titleLabel?.textAlignment = .center
        button.titleLabel?.font = UIFont.systemFont(ofSize: 12, weight: .medium)
        
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOffset = CGSize(width: 0, height: 2)
        button.layer.shadowRadius = 4
        button.layer.shadowOpacity = 0.1
    }
    
    private func setupActions() {
        cancelButton.addTarget(self, action: #selector(cancelTapped), for: .touchUpInside)
        confirmButton.addTarget(self, action: #selector(confirmTapped), for: .touchUpInside)
        
        todayButton.addTarget(self, action: #selector(todayTapped), for: .touchUpInside)
        tomorrowButton.addTarget(self, action: #selector(tomorrowTapped), for: .touchUpInside)
        dayAfterButton.addTarget(self, action: #selector(dayAfterTapped), for: .touchUpInside)
    }
    
    @objc private func cancelTapped() {
        dismiss(animated: true)
    }
    
    @objc private func confirmTapped() {
        delegate?.didSelectDate(datePicker.date)
        dismiss(animated: true)
    }
    
    @objc private func todayTapped() {
        selectQuickDate(Date(), button: todayButton)
    }
    
    @objc private func tomorrowTapped() {
        let tomorrow = Calendar.current.date(byAdding: .day, value: 1, to: Date()) ?? Date()
        selectQuickDate(tomorrow, button: tomorrowButton)
    }
    
    @objc private func dayAfterTapped() {
        let dayAfter = Calendar.current.date(byAdding: .day, value: 2, to: Date()) ?? Date()
        selectQuickDate(dayAfter, button: dayAfterButton)
    }
    
    private func selectQuickDate(_ date: Date, button: UIButton) {
        datePicker.date = date
        
        UIView.animate(withDuration: 0.2) {
     
            [self.todayButton, self.tomorrowButton, self.dayAfterButton].forEach { btn in
                btn.backgroundColor = .systemGray6
                btn.setTitleColor(.systemBlue, for: .normal)
                btn.transform = .identity
            }
            
            button.backgroundColor = .systemBlue
            button.setTitleColor(.white, for: .normal)
            button.transform = CGAffineTransform(scaleX: 1.05, y: 1.05)
        }
       
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            UIView.animate(withDuration: 0.2) {
                button.transform = .identity
            }
        }
    }
}
