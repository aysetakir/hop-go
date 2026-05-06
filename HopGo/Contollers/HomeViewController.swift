//
//  HomeViewController.swift
//  HopGo
//
//  Created by Ayşegül takır on 12.09.2025.
//

import UIKit

class HomeViewController: BaseViewController {
    
    private let cardView = UIView()
    private let headText = UILabel()
    
    private let fromLocationView = UIView()
    private let fromTitleLabel = UILabel()
    private let fromLocationLabel = UILabel()
    private let fromIconImageView = UIImageView()
    
    private let toLocationView = UIView()
    private let toTitleLabel = UILabel()
    private let toLocationLabel = UILabel()
    private let toIconImageView = UIImageView()
    
    private let swapButton = UIButton(type: .system)
    private let dateSelectionView = UIView()
    private let dateTitleLabel = UILabel()
    private let dateValueLabel = UILabel()
    private let dateIconImageView = UIImageView()
    private let searchButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        setupStyling()
        setupActions()
    }
    
    private func setupUI() {
        contentView.addSubview(cardView)
        redTopView.addSubview(headText)
        
        cardView.addSubview(fromLocationView)
        cardView.addSubview(toLocationView)
        cardView.addSubview(swapButton)
        cardView.addSubview(dateSelectionView)
        cardView.addSubview(searchButton)
        
        fromLocationView.addSubview(fromIconImageView)
        fromLocationView.addSubview(fromTitleLabel)
        fromLocationView.addSubview(fromLocationLabel)
        
        toLocationView.addSubview(toIconImageView)
        toLocationView.addSubview(toTitleLabel)
        toLocationView.addSubview(toLocationLabel)
        
        dateSelectionView.addSubview(dateIconImageView)
        dateSelectionView.addSubview(dateTitleLabel)
        dateSelectionView.addSubview(dateValueLabel)
        
        [cardView, headText, fromLocationView, toLocationView, swapButton, dateSelectionView, searchButton,
         fromTitleLabel, fromLocationLabel, fromIconImageView,
         toTitleLabel, toLocationLabel, toIconImageView,
         dateIconImageView, dateTitleLabel, dateValueLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            cardView.topAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.topAnchor, constant: -50),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            headText.centerYAnchor.constraint(equalTo: redTopView.centerYAnchor),
            headText.centerXAnchor.constraint(equalTo: redTopView.centerXAnchor),
            
            fromLocationView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 30),
            fromLocationView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            fromLocationView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -60),
            fromLocationView.heightAnchor.constraint(equalToConstant: 60),
            
            fromIconImageView.leadingAnchor.constraint(equalTo: fromLocationView.leadingAnchor, constant: 16),
            fromIconImageView.centerYAnchor.constraint(equalTo: fromLocationView.centerYAnchor),
            fromIconImageView.widthAnchor.constraint(equalToConstant: 20),
            fromIconImageView.heightAnchor.constraint(equalToConstant: 20),
            
            fromTitleLabel.leadingAnchor.constraint(equalTo: fromIconImageView.trailingAnchor, constant: 12),
            fromTitleLabel.topAnchor.constraint(equalTo: fromLocationView.topAnchor, constant: 8),
            fromTitleLabel.trailingAnchor.constraint(equalTo: fromLocationView.trailingAnchor, constant: -16),
            
            fromLocationLabel.leadingAnchor.constraint(equalTo: fromTitleLabel.leadingAnchor),
            fromLocationLabel.bottomAnchor.constraint(equalTo: fromLocationView.bottomAnchor, constant: -8),
            fromLocationLabel.trailingAnchor.constraint(equalTo: fromLocationView.trailingAnchor, constant: -16),
            
            swapButton.centerYAnchor.constraint(equalTo: fromLocationView.bottomAnchor, constant: 15),
            swapButton.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),
            swapButton.widthAnchor.constraint(equalToConstant: 40),
            swapButton.heightAnchor.constraint(equalToConstant: 40),
            
            toLocationView.topAnchor.constraint(equalTo: fromLocationView.bottomAnchor, constant: 30),
            toLocationView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            toLocationView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -60),
            toLocationView.heightAnchor.constraint(equalToConstant: 60),
            
            toIconImageView.leadingAnchor.constraint(equalTo: toLocationView.leadingAnchor, constant: 16),
            toIconImageView.centerYAnchor.constraint(equalTo: toLocationView.centerYAnchor),
            toIconImageView.widthAnchor.constraint(equalToConstant: 20),
            toIconImageView.heightAnchor.constraint(equalToConstant: 20),
            
            toTitleLabel.leadingAnchor.constraint(equalTo: toIconImageView.trailingAnchor, constant: 12),
            toTitleLabel.topAnchor.constraint(equalTo: toLocationView.topAnchor, constant: 8),
            toTitleLabel.trailingAnchor.constraint(equalTo: toLocationView.trailingAnchor, constant: -16),
            
            toLocationLabel.leadingAnchor.constraint(equalTo: toTitleLabel.leadingAnchor),
            toLocationLabel.bottomAnchor.constraint(equalTo: toLocationView.bottomAnchor, constant: -8),
            toLocationLabel.trailingAnchor.constraint(equalTo: toLocationView.trailingAnchor, constant: -16),
            
            dateSelectionView.topAnchor.constraint(equalTo: toLocationView.bottomAnchor, constant: 20),
            dateSelectionView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            dateSelectionView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),
            dateSelectionView.heightAnchor.constraint(equalToConstant: 60),
            
            dateIconImageView.leadingAnchor.constraint(equalTo: dateSelectionView.leadingAnchor, constant: 16),
            dateIconImageView.centerYAnchor.constraint(equalTo: dateSelectionView.centerYAnchor),
            dateIconImageView.widthAnchor.constraint(equalToConstant: 20),
            dateIconImageView.heightAnchor.constraint(equalToConstant: 20),
            
            dateTitleLabel.leadingAnchor.constraint(equalTo: dateIconImageView.trailingAnchor, constant: 12),
            dateTitleLabel.topAnchor.constraint(equalTo: dateSelectionView.topAnchor, constant: 8),
            dateTitleLabel.trailingAnchor.constraint(equalTo: dateSelectionView.trailingAnchor, constant: -16),
            
            dateValueLabel.leadingAnchor.constraint(equalTo: dateTitleLabel.leadingAnchor),
            dateValueLabel.bottomAnchor.constraint(equalTo: dateSelectionView.bottomAnchor, constant: -8),
            dateValueLabel.trailingAnchor.constraint(equalTo: dateSelectionView.trailingAnchor, constant: -16),
            
            searchButton.topAnchor.constraint(equalTo: dateSelectionView.bottomAnchor, constant: 30),
            searchButton.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            searchButton.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),
            searchButton.heightAnchor.constraint(equalToConstant: 50),
            searchButton.bottomAnchor.constraint(lessThanOrEqualTo: cardView.bottomAnchor, constant: -20)
        ])
    }
    
    private func setupStyling() {
        contentView.backgroundColor = .systemBackground
        
        cardView.backgroundColor = .white
        cardView.layer.cornerRadius = 16
        cardView.layer.shadowColor = UIColor.black.cgColor
        cardView.layer.shadowOffset = CGSize(width: 0, height: 8)
        cardView.layer.shadowRadius = 16
        cardView.layer.shadowOpacity = 0.3
        
        headText.text = "HopGo"
        headText.textColor = .white
        headText.font = UIFont.systemFont(ofSize: 30, weight: .bold)
        headText.textAlignment = .center
        headText.isUserInteractionEnabled = false
        
        fromLocationView.backgroundColor = .white
        fromLocationView.layer.cornerRadius = 12
        fromLocationView.layer.borderWidth = 1
        fromLocationView.layer.borderColor = UIColor.systemGray4.cgColor
        
        fromIconImageView.image = UIImage(systemName: "location.fill")
        fromIconImageView.tintColor = .systemGray4
        fromIconImageView.contentMode = .scaleAspectFit
        
        fromTitleLabel.text = "NEREDEN"
        fromTitleLabel.font = UIFont.systemFont(ofSize: 12, weight: .medium)
        fromTitleLabel.textColor = .red
        
        fromLocationLabel.text = "İstanbul"
        fromLocationLabel.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        fromLocationLabel.textColor = .systemGray
        
        toLocationView.backgroundColor = .white
        toLocationView.layer.cornerRadius = 12
        toLocationView.layer.borderWidth = 1
        toLocationView.layer.borderColor = UIColor.systemGray4.cgColor
        
        toIconImageView.image = UIImage(systemName: "location.fill")
        toIconImageView.tintColor = .systemGray4
        toIconImageView.contentMode = .scaleAspectFit
        
        toTitleLabel.text = "NEREYE"
        toTitleLabel.font = UIFont.systemFont(ofSize: 12, weight: .medium)
        toTitleLabel.textColor = .red
        
        toLocationLabel.text = "Ankara"
        toLocationLabel.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        toLocationLabel.textColor = .systemGray
        
        swapButton.setTitle("⇅", for: .normal)
        swapButton.setTitleColor(.systemRed, for: .normal)
        swapButton.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        swapButton.backgroundColor = .white
        swapButton.layer.cornerRadius = 20
        swapButton.layer.borderWidth = 2
        swapButton.layer.borderColor = UIColor.systemRed.cgColor
        
        dateSelectionView.backgroundColor = .white
        dateSelectionView.layer.cornerRadius = 12
        dateSelectionView.layer.borderWidth = 1
        dateSelectionView.layer.borderColor = UIColor.systemGray4.cgColor
        
        dateIconImageView.image = UIImage(systemName: "calendar")
        dateIconImageView.tintColor = .systemGray4
        dateIconImageView.contentMode = .scaleAspectFit
        
        dateTitleLabel.text = "TARİH"
        dateTitleLabel.font = UIFont.systemFont(ofSize: 12, weight: .medium)
        dateTitleLabel.textColor = .systemRed
        
        let today = Date()
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "tr_TR")
        formatter.dateFormat = "dd/MM/yyyy"
        dateValueLabel.text = formatter.string(from: today)
        dateValueLabel.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        dateValueLabel.textColor = .label
        
        searchButton.setTitle("Otobüs Bileti Bul", for: .normal)
        searchButton.setTitleColor(.white, for: .normal)
        searchButton.backgroundColor = .systemRed
        searchButton.layer.cornerRadius = 25
        searchButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
    }
    
    private func setupActions() {
        let fromTapGesture = UITapGestureRecognizer(target: self, action: #selector(fromLocationTapped))
        fromLocationView.addGestureRecognizer(fromTapGesture)
        fromLocationView.isUserInteractionEnabled = true
        
        let toTapGesture = UITapGestureRecognizer(target: self, action: #selector(toLocationTapped))
        toLocationView.addGestureRecognizer(toTapGesture)
        toLocationView.isUserInteractionEnabled = true
        
        let dateTapGesture = UITapGestureRecognizer(target: self, action: #selector(dateTapped))
        dateSelectionView.addGestureRecognizer(dateTapGesture)
        dateSelectionView.isUserInteractionEnabled = true
        
        swapButton.addTarget(self, action: #selector(swapButtonTapped), for: .touchUpInside)
        searchButton.addTarget(self, action: #selector(searchButtonTapped), for: .touchUpInside)
    }
    
    @objc private func fromLocationTapped() {
        presentCitySelection(isFromLocation: true)
    }
    
    @objc private func toLocationTapped() {
        presentCitySelection(isFromLocation: false)
    }
    
    @objc private func dateTapped() {
        print("Tarih seçimi")
        presentDatePicker()
    }
    
    @objc private func swapButtonTapped() {
        let fromText = fromLocationLabel.text
        let toText = toLocationLabel.text
        
        fromLocationLabel.text = toText
        toLocationLabel.text = fromText
        
        UIView.animate(withDuration: 0.3) {
            self.swapButton.transform = CGAffineTransform(rotationAngle: .pi)
        } completion: { _ in
            UIView.animate(withDuration: 0.3) {
                self.swapButton.transform = .identity
            }
        }
    }
    
    @objc private func searchButtonTapped() {
        let fromCity = fromLocationLabel.text ?? "İstanbul"
        let toCity = toLocationLabel.text ?? "Ankara"
        let date = dateValueLabel.text ?? "Tarih Seçilmedi"
        
        print("Arama: \(fromCity) → \(toCity), \(date)")
        
        let busListVC = BusListViewController(fromCity: fromCity, toCity: toCity, date: date)
        busListVC.modalPresentationStyle = .fullScreen
        present(busListVC, animated: true)
    }
    
    private func presentCitySelection(isFromLocation: Bool) {
        let citySelectionVC = CitySelectionViewController()
        citySelectionVC.delegate = self
        citySelectionVC.isFromLocation = isFromLocation
        citySelectionVC.modalPresentationStyle = .fullScreen
        present(citySelectionVC, animated: true)
    }
    
    private func presentDatePicker() {
        let datePickerVC = DatePickerViewController()
        datePickerVC.delegate = self
        datePickerVC.modalPresentationStyle = .pageSheet
        
        if let sheet = datePickerVC.sheetPresentationController {
            sheet.detents = [.medium()]
            sheet.prefersGrabberVisible = true
        }
        
        present(datePickerVC, animated: true)
    }
    
    private func updateSelectedDate(_ date: Date) {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "tr_TR")
        formatter.dateFormat = "dd/MM/yyyy"
        
        let formattedDate = formatter.string(from: date)
        dateValueLabel.text = formattedDate
        
        print("Seçilen tarih: \(formattedDate)")
    }
}

extension HomeViewController: DatePickerDelegate {
    func didSelectDate(_ date: Date) {
        updateSelectedDate(date)
    }
}

extension HomeViewController: CitySelectionDelegate {
    func didSelectCity(_ city: String, isFromLocation: Bool) {
        if isFromLocation {
            fromLocationLabel.text = city
        } else {
            toLocationLabel.text = city
        }
    }
}
