//
//  SeatSelectionViewController.swift
//  HopGo
//
//  Created by naxxt on 14.09.2025.
//

import UIKit
 

class SeatSelectionViewController: BaseViewController {
    
    private var selectedBus: Bus
    private var seats: [Seat] = []
    private var selectedSeats: [Seat] = []
    private let maxSeats = 5
    
    private var fromCity: String
    private var toCity: String
    private var selectedDate: String
    
    private let scrollView = UIScrollView()
    private let containerView = UIView()
    private let busInfoView = UIView()
    private let busNameLabel = UILabel()
    private let routeLabel = UILabel()
    private let timeLabel = UILabel()
    
    private let legendView = UIView()
    private let availableLegend = UIView()
    private let occupiedLegend = UIView()
    private let selectedLegend = UIView()
    private let availableLabel = UILabel()
    private let occupiedLabel = UILabel()
    private let selectedLabel = UILabel()
    
    private let seatCollectionView = UICollectionView(frame: .zero, collectionViewLayout: BusSeatLayout())
    private let continueButton = UIButton(type: .system)
    private let closeButton = UIButton(type: .system)
    private let titleLabel = UILabel()
    
    init(selectedBus: Bus, fromCity: String, toCity: String, selectedDate: String) {
        self.selectedBus = selectedBus
        self.fromCity = fromCity
        self.toCity = toCity
        self.selectedDate = selectedDate
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupSeats()
        setupUI()
        setupConstraints()
        setupStyling()
    }
    
    private func setupSeats() {
        var seatNumber = 1
        
        for row in 1...15 {
            let seatA = Seat(number: "\(seatNumber)", status: generateRandomStatus(), row: row, position: 0)
            seatNumber += 1
            
            let seatB = Seat(number: "\(seatNumber)", status: generateRandomStatus(), row: row, position: 1)
            seatNumber += 1
            
            let seatC = Seat(number: "\(seatNumber)", status: generateRandomStatus(), row: row, position: 2)
            seatNumber += 1
            
            seats.append(contentsOf: [seatA, seatB, seatC])
        }
    }
    
    private func generateRandomStatus() -> SeatStatus {
        let random = Int.random(in: 1...10)
        return random <= 7 ? .available : .occupied
    }
    
    private func setupUI() {
        redTopView.addSubview(closeButton)
        redTopView.addSubview(titleLabel)
        
        contentView.addSubview(scrollView)
        scrollView.addSubview(containerView)
        
        containerView.addSubview(busInfoView)
        containerView.addSubview(legendView)
        containerView.addSubview(seatCollectionView)
        containerView.addSubview(continueButton)
        
        busInfoView.addSubview(busNameLabel)
        busInfoView.addSubview(routeLabel)
        busInfoView.addSubview(timeLabel)
        
        legendView.addSubview(availableLegend)
        legendView.addSubview(occupiedLegend)
        legendView.addSubview(selectedLegend)
        legendView.addSubview(availableLabel)
        legendView.addSubview(occupiedLabel)
        legendView.addSubview(selectedLabel)
        
        seatCollectionView.delegate = self
        seatCollectionView.dataSource = self
        seatCollectionView.register(SeatCollectionViewCell.self, forCellWithReuseIdentifier: "SeatCell")
        seatCollectionView.backgroundColor = .clear
        seatCollectionView.isScrollEnabled = true
        seatCollectionView.showsVerticalScrollIndicator = false
        
        [scrollView, containerView, busInfoView, busNameLabel, routeLabel, timeLabel,
         legendView, availableLegend, occupiedLegend, selectedLegend,
         availableLabel, occupiedLabel, selectedLabel,
         seatCollectionView, continueButton, closeButton, titleLabel].forEach {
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
            
            busInfoView.topAnchor.constraint(equalTo: containerView.safeAreaLayoutGuide.topAnchor, constant: 16),
            busInfoView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            busInfoView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            busInfoView.heightAnchor.constraint(equalToConstant: 80),
            
            busNameLabel.leadingAnchor.constraint(equalTo: busInfoView.leadingAnchor, constant: 16),
            busNameLabel.topAnchor.constraint(equalTo: busInfoView.topAnchor, constant: 12),
            busNameLabel.trailingAnchor.constraint(equalTo: busInfoView.trailingAnchor, constant: -16),
            
            routeLabel.leadingAnchor.constraint(equalTo: busInfoView.leadingAnchor, constant: 16),
            routeLabel.topAnchor.constraint(equalTo: busNameLabel.bottomAnchor, constant: 4),
            routeLabel.trailingAnchor.constraint(equalTo: busInfoView.trailingAnchor, constant: -16),
            
            timeLabel.leadingAnchor.constraint(equalTo: busInfoView.leadingAnchor, constant: 16),
            timeLabel.bottomAnchor.constraint(equalTo: busInfoView.bottomAnchor, constant: -12),
            timeLabel.trailingAnchor.constraint(equalTo: busInfoView.trailingAnchor, constant: -16),
            
            legendView.topAnchor.constraint(equalTo: busInfoView.bottomAnchor, constant: 16),
            legendView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            legendView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            legendView.heightAnchor.constraint(equalToConstant: 50),
            
            availableLegend.leadingAnchor.constraint(equalTo: legendView.leadingAnchor, constant: 16),
            availableLegend.centerYAnchor.constraint(equalTo: legendView.centerYAnchor),
            availableLegend.widthAnchor.constraint(equalToConstant: 20),
            availableLegend.heightAnchor.constraint(equalToConstant: 20),
            
            availableLabel.leadingAnchor.constraint(equalTo: availableLegend.trailingAnchor, constant: 8),
            availableLabel.centerYAnchor.constraint(equalTo: availableLegend.centerYAnchor),
            
            occupiedLegend.centerXAnchor.constraint(equalTo: legendView.centerXAnchor, constant: -20),
            occupiedLegend.centerYAnchor.constraint(equalTo: legendView.centerYAnchor),
            occupiedLegend.widthAnchor.constraint(equalToConstant: 20),
            occupiedLegend.heightAnchor.constraint(equalToConstant: 20),
            
            occupiedLabel.leadingAnchor.constraint(equalTo: occupiedLegend.trailingAnchor, constant: 8),
            occupiedLabel.centerYAnchor.constraint(equalTo: occupiedLegend.centerYAnchor),
            
            selectedLegend.trailingAnchor.constraint(equalTo: selectedLabel.leadingAnchor, constant: -8),
            selectedLegend.centerYAnchor.constraint(equalTo: legendView.centerYAnchor),
            selectedLegend.widthAnchor.constraint(equalToConstant: 20),
            selectedLegend.heightAnchor.constraint(equalToConstant: 20),
            
            selectedLabel.trailingAnchor.constraint(equalTo: legendView.trailingAnchor, constant: -16),
            selectedLabel.centerYAnchor.constraint(equalTo: legendView.centerYAnchor),
            
            seatCollectionView.topAnchor.constraint(equalTo: legendView.bottomAnchor, constant: 16),
            seatCollectionView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            seatCollectionView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            seatCollectionView.heightAnchor.constraint(equalToConstant: 800),
            
            continueButton.topAnchor.constraint(equalTo: seatCollectionView.bottomAnchor, constant: 30),
            continueButton.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            continueButton.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            continueButton.heightAnchor.constraint(equalToConstant: 50),
            continueButton.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -30)
        ])
    }
    
    private func setupStyling() {
        contentView.backgroundColor = .systemGray6
        
        titleLabel.text = "Koltuk Seçimi"
        titleLabel.textColor = .white
        titleLabel.font = UIFont.boldSystemFont(ofSize: 18)
        
        closeButton.setTitle("←", for: .normal)
        closeButton.setTitleColor(.white, for: .normal)
        closeButton.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        closeButton.addTarget(self, action: #selector(closeButtonTapped), for: .touchUpInside)
        
        busInfoView.backgroundColor = .white
        busInfoView.layer.cornerRadius = 12
        busInfoView.layer.shadowColor = UIColor.black.cgColor
        busInfoView.layer.shadowOffset = CGSize(width: 0, height: 2)
        busInfoView.layer.shadowRadius = 4
        busInfoView.layer.shadowOpacity = 0.1
        
        busNameLabel.text = selectedBus.busName
        busNameLabel.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        busNameLabel.textColor = .black
        
        routeLabel.text = "\(fromCity) → \(toCity)"
        routeLabel.font = UIFont.systemFont(ofSize: 14)
        routeLabel.textColor = .systemGray
        
        timeLabel.text = "\(selectedBus.departureTime) - \(selectedBus.arrivalTime) (\(selectedBus.duration))"
        timeLabel.font = UIFont.systemFont(ofSize: 14)
        timeLabel.textColor = .systemBlue
        
        legendView.backgroundColor = .white
        legendView.layer.cornerRadius = 12
        
        availableLegend.backgroundColor = .systemBlue
        availableLegend.layer.cornerRadius = 4
        
        occupiedLegend.backgroundColor = .systemGray
        occupiedLegend.layer.cornerRadius = 4
        
        selectedLegend.backgroundColor = .systemRed
        selectedLegend.layer.cornerRadius = 4
        
        availableLabel.text = "Boş"
        availableLabel.font = UIFont.systemFont(ofSize: 12)
        availableLabel.textColor = .black
        
        occupiedLabel.text = "Dolu"
        occupiedLabel.font = UIFont.systemFont(ofSize: 12)
        occupiedLabel.textColor = .black
        
        selectedLabel.text = "Seçili"
        selectedLabel.font = UIFont.systemFont(ofSize: 12)
        selectedLabel.textColor = .black
        
        continueButton.setTitle("Devam Et (0/\(maxSeats))", for: .normal)
        continueButton.setTitleColor(.white, for: .normal)
        continueButton.backgroundColor = .systemGray
        continueButton.layer.cornerRadius = 25
        continueButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        continueButton.isEnabled = false
        continueButton.addTarget(self, action: #selector(continueButtonTapped), for: .touchUpInside)
    }
    
    private func updateContinueButton() {
        let selectedCount = selectedSeats.count
        continueButton.setTitle("Devam Et (\(selectedCount)/\(maxSeats))", for: .normal)
        
        if selectedCount > 0 {
            continueButton.backgroundColor = .systemRed
            continueButton.isEnabled = true
        } else {
            continueButton.backgroundColor = .systemGray
            continueButton.isEnabled = false
        }
    }
    
    @objc private func closeButtonTapped() {
        dismiss(animated: true)
    }
    
    @objc private func continueButtonTapped() {
        let seatNumbers = selectedSeats.map { $0.number }.joined(separator: ", ")
        print("Seçilen koltuklar: \(seatNumbers)")
        
        let passengerInfoVC = PassengerInfoViewController(
            selectedBus: selectedBus,
            selectedSeats: selectedSeats,
            fromCity: fromCity,
            toCity: toCity,
            travelDate: selectedDate
        )
        passengerInfoVC.modalPresentationStyle = .fullScreen
        present(passengerInfoVC, animated: true)
    }
}

extension SeatSelectionViewController: UICollectionViewDataSource, UICollectionViewDelegate {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return seats.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SeatCell", for: indexPath) as! SeatCollectionViewCell
        let seat = seats[indexPath.item]
        cell.configure(with: seat)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        var seat = seats[indexPath.item]
        
        guard seat.status != .occupied else {
            print("Dolu koltuğa tıklandı: \(seat.number)")
            return
        }
        
        print("Koltuk tıklandı: \(seat.number)")
        
        if seat.status == .available {
            if selectedSeats.count >= maxSeats {
                let alert = UIAlertController(title: "Uyarı", message: "Maksimum \(maxSeats) koltuk seçebilirsiniz", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "Tamam", style: .default))
                present(alert, animated: true)
                return
            }
            
            seat.status = .selected
            selectedSeats.append(seat)
            print("Koltuk seçildi: \(seat.number)")
        } else {
            seat.status = .available
            selectedSeats.removeAll { $0.number == seat.number }
            print("Koltuk seçimi kaldırıldı: \(seat.number)")
        }
        
        seats[indexPath.item] = seat
        collectionView.reloadItems(at: [indexPath])
        updateContinueButton()
    }
}


