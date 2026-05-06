//
//  TicketSummaryViewController.swift
//  HopGo
//
//  Created by Ayşegül takır on 14.09.2025.
//
 
import UIKit

class TicketSummaryViewController: BaseViewController {
    
    private var selectedBus: Bus
    private var selectedSeats: [Seat]
    private var passengerInfos: [PassengerInfo]
    private var fromCity: String
    private var toCity: String
    private var travelDate: String
    
    private let scrollView = UIScrollView()
    private let containerView = UIView()
    
    private let closeButton = UIButton(type: .system)
    private let titleLabel = UILabel()
    
    private let tripInfoView = UIView()
    private let tripInfoTitle = UILabel()
    private let routeLabel = UILabel()
    private let dateLabel = UILabel()
    private let timeLabel = UILabel()
    private let durationLabel = UILabel()
    
    private let busInfoView = UIView()
    private let busInfoTitle = UILabel()
    private let busNameLabel = UILabel()
    private let busImageView = UIImageView()
    
    private let seatInfoView = UIView()
    private let seatInfoTitle = UILabel()
    private let seatNumbersLabel = UILabel()
    private let seatCountLabel = UILabel()
    
    private let priceInfoView = UIView()
    private let priceInfoTitle = UILabel()
    private let pricePerSeatLabel = UILabel()
    private let totalSeatsLabel = UILabel()
    private let subtotalLabel = UILabel()
    private let serviceFeeLabel = UILabel()
    private let totalPriceLabel = UILabel()

    private let passengerInfoView = UIView()
    private let passengerInfoTitle = UILabel()
    private let passengerNoticeLabel = UILabel()
    
    private let backButton = UIButton(type: .system)
    private let confirmButton = UIButton(type: .system)
    
    init(selectedBus: Bus, selectedSeats: [Seat], passengerInfos: [PassengerInfo], fromCity: String, toCity: String, travelDate: String) {
        self.selectedBus = selectedBus
        self.selectedSeats = selectedSeats
        self.passengerInfos = passengerInfos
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
        populateData()
    }
    
    private func setupUI() {
        redTopView.addSubview(closeButton)
        redTopView.addSubview(titleLabel)
        
        contentView.addSubview(scrollView)
        scrollView.addSubview(containerView)
        
        containerView.addSubview(tripInfoView)
        containerView.addSubview(busInfoView)
        containerView.addSubview(seatInfoView)
        containerView.addSubview(priceInfoView)
        containerView.addSubview(passengerInfoView)
        containerView.addSubview(backButton)
        containerView.addSubview(confirmButton)
        
        tripInfoView.addSubview(tripInfoTitle)
        tripInfoView.addSubview(routeLabel)
        tripInfoView.addSubview(dateLabel)
        tripInfoView.addSubview(timeLabel)
        tripInfoView.addSubview(durationLabel)
        
        busInfoView.addSubview(busInfoTitle)
        busInfoView.addSubview(busNameLabel)
        busInfoView.addSubview(busImageView)
        
        seatInfoView.addSubview(seatInfoTitle)
        seatInfoView.addSubview(seatNumbersLabel)
        seatInfoView.addSubview(seatCountLabel)
        
        priceInfoView.addSubview(priceInfoTitle)
        priceInfoView.addSubview(pricePerSeatLabel)
        priceInfoView.addSubview(totalSeatsLabel)
        priceInfoView.addSubview(subtotalLabel)
        priceInfoView.addSubview(serviceFeeLabel)
        priceInfoView.addSubview(totalPriceLabel)
        
        passengerInfoView.addSubview(passengerInfoTitle)
        passengerInfoView.addSubview(passengerNoticeLabel)
        
        [scrollView, containerView, tripInfoView, busInfoView, seatInfoView, priceInfoView, passengerInfoView,
         closeButton, titleLabel, tripInfoTitle, routeLabel, dateLabel, timeLabel, durationLabel,
         busInfoTitle, busNameLabel, busImageView, seatInfoTitle, seatNumbersLabel, seatCountLabel,
         priceInfoTitle, pricePerSeatLabel, totalSeatsLabel, subtotalLabel, serviceFeeLabel, totalPriceLabel,
         passengerInfoTitle, passengerNoticeLabel, backButton, confirmButton].forEach {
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
            
            tripInfoView.topAnchor.constraint(equalTo: containerView.safeAreaLayoutGuide.topAnchor, constant: 20),
            tripInfoView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            tripInfoView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            
            tripInfoTitle.topAnchor.constraint(equalTo: tripInfoView.topAnchor, constant: 16),
            tripInfoTitle.leadingAnchor.constraint(equalTo: tripInfoView.leadingAnchor, constant: 16),
            tripInfoTitle.trailingAnchor.constraint(equalTo: tripInfoView.trailingAnchor, constant: -16),
            
            routeLabel.topAnchor.constraint(equalTo: tripInfoTitle.bottomAnchor, constant: 12),
            routeLabel.leadingAnchor.constraint(equalTo: tripInfoView.leadingAnchor, constant: 16),
            routeLabel.trailingAnchor.constraint(equalTo: tripInfoView.trailingAnchor, constant: -16),
            
            dateLabel.topAnchor.constraint(equalTo: routeLabel.bottomAnchor, constant: 8),
            dateLabel.leadingAnchor.constraint(equalTo: tripInfoView.leadingAnchor, constant: 16),
            dateLabel.trailingAnchor.constraint(equalTo: tripInfoView.trailingAnchor, constant: -16),
            
            timeLabel.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: 8),
            timeLabel.leadingAnchor.constraint(equalTo: tripInfoView.leadingAnchor, constant: 16),
            timeLabel.trailingAnchor.constraint(equalTo: tripInfoView.trailingAnchor, constant: -16),
            
            durationLabel.topAnchor.constraint(equalTo: timeLabel.bottomAnchor, constant: 8),
            durationLabel.leadingAnchor.constraint(equalTo: tripInfoView.leadingAnchor, constant: 16),
            durationLabel.trailingAnchor.constraint(equalTo: tripInfoView.trailingAnchor, constant: -16),
            durationLabel.bottomAnchor.constraint(equalTo: tripInfoView.bottomAnchor, constant: -16),
            
            busInfoView.topAnchor.constraint(equalTo: tripInfoView.bottomAnchor, constant: 16),
            busInfoView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            busInfoView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            
            busInfoTitle.topAnchor.constraint(equalTo: busInfoView.topAnchor, constant: 16),
            busInfoTitle.leadingAnchor.constraint(equalTo: busInfoView.leadingAnchor, constant: 16),
            busInfoTitle.trailingAnchor.constraint(equalTo: busInfoView.trailingAnchor, constant: -16),
            
            busImageView.topAnchor.constraint(equalTo: busInfoTitle.bottomAnchor, constant: 12),
            busImageView.leadingAnchor.constraint(equalTo: busInfoView.leadingAnchor, constant: 16),
            busImageView.widthAnchor.constraint(equalToConstant: 60),
            busImageView.heightAnchor.constraint(equalToConstant: 40),
            
            busNameLabel.centerYAnchor.constraint(equalTo: busImageView.centerYAnchor),
            busNameLabel.leadingAnchor.constraint(equalTo: busImageView.trailingAnchor, constant: 16),
            busNameLabel.trailingAnchor.constraint(equalTo: busInfoView.trailingAnchor, constant: -16),
            busNameLabel.bottomAnchor.constraint(equalTo: busInfoView.bottomAnchor, constant: -16),
            
            seatInfoView.topAnchor.constraint(equalTo: busInfoView.bottomAnchor, constant: 16),
            seatInfoView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            seatInfoView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            
            seatInfoTitle.topAnchor.constraint(equalTo: seatInfoView.topAnchor, constant: 16),
            seatInfoTitle.leadingAnchor.constraint(equalTo: seatInfoView.leadingAnchor, constant: 16),
            seatInfoTitle.trailingAnchor.constraint(equalTo: seatInfoView.trailingAnchor, constant: -16),
            
            seatNumbersLabel.topAnchor.constraint(equalTo: seatInfoTitle.bottomAnchor, constant: 12),
            seatNumbersLabel.leadingAnchor.constraint(equalTo: seatInfoView.leadingAnchor, constant: 16),
            seatNumbersLabel.trailingAnchor.constraint(equalTo: seatInfoView.trailingAnchor, constant: -16),
            
            seatCountLabel.topAnchor.constraint(equalTo: seatNumbersLabel.bottomAnchor, constant: 8),
            seatCountLabel.leadingAnchor.constraint(equalTo: seatInfoView.leadingAnchor, constant: 16),
            seatCountLabel.trailingAnchor.constraint(equalTo: seatInfoView.trailingAnchor, constant: -16),
            seatCountLabel.bottomAnchor.constraint(equalTo: seatInfoView.bottomAnchor, constant: -16),
            
            priceInfoView.topAnchor.constraint(equalTo: seatInfoView.bottomAnchor, constant: 16),
            priceInfoView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            priceInfoView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            
            priceInfoTitle.topAnchor.constraint(equalTo: priceInfoView.topAnchor, constant: 16),
            priceInfoTitle.leadingAnchor.constraint(equalTo: priceInfoView.leadingAnchor, constant: 16),
            priceInfoTitle.trailingAnchor.constraint(equalTo: priceInfoView.trailingAnchor, constant: -16),
            
            pricePerSeatLabel.topAnchor.constraint(equalTo: priceInfoTitle.bottomAnchor, constant: 12),
            pricePerSeatLabel.leadingAnchor.constraint(equalTo: priceInfoView.leadingAnchor, constant: 16),
            pricePerSeatLabel.trailingAnchor.constraint(equalTo: priceInfoView.trailingAnchor, constant: -16),
            
            totalSeatsLabel.topAnchor.constraint(equalTo: pricePerSeatLabel.bottomAnchor, constant: 8),
            totalSeatsLabel.leadingAnchor.constraint(equalTo: priceInfoView.leadingAnchor, constant: 16),
            totalSeatsLabel.trailingAnchor.constraint(equalTo: priceInfoView.trailingAnchor, constant: -16),
            
            subtotalLabel.topAnchor.constraint(equalTo: totalSeatsLabel.bottomAnchor, constant: 8),
            subtotalLabel.leadingAnchor.constraint(equalTo: priceInfoView.leadingAnchor, constant: 16),
            subtotalLabel.trailingAnchor.constraint(equalTo: priceInfoView.trailingAnchor, constant: -16),
            
            serviceFeeLabel.topAnchor.constraint(equalTo: subtotalLabel.bottomAnchor, constant: 8),
            serviceFeeLabel.leadingAnchor.constraint(equalTo: priceInfoView.leadingAnchor, constant: 16),
            serviceFeeLabel.trailingAnchor.constraint(equalTo: priceInfoView.trailingAnchor, constant: -16),
            
            totalPriceLabel.topAnchor.constraint(equalTo: serviceFeeLabel.bottomAnchor, constant: 12),
            totalPriceLabel.leadingAnchor.constraint(equalTo: priceInfoView.leadingAnchor, constant: 16),
            totalPriceLabel.trailingAnchor.constraint(equalTo: priceInfoView.trailingAnchor, constant: -16),
            totalPriceLabel.bottomAnchor.constraint(equalTo: priceInfoView.bottomAnchor, constant: -16),
            
            passengerInfoView.topAnchor.constraint(equalTo: priceInfoView.bottomAnchor, constant: 16),
            passengerInfoView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            passengerInfoView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            
            passengerInfoTitle.topAnchor.constraint(equalTo: passengerInfoView.topAnchor, constant: 16),
            passengerInfoTitle.leadingAnchor.constraint(equalTo: passengerInfoView.leadingAnchor, constant: 16),
            passengerInfoTitle.trailingAnchor.constraint(equalTo: passengerInfoView.trailingAnchor, constant: -16),
            
            passengerNoticeLabel.topAnchor.constraint(equalTo: passengerInfoTitle.bottomAnchor, constant: 12),
            passengerNoticeLabel.leadingAnchor.constraint(equalTo: passengerInfoView.leadingAnchor, constant: 16),
            passengerNoticeLabel.trailingAnchor.constraint(equalTo: passengerInfoView.trailingAnchor, constant: -16),
            passengerNoticeLabel.bottomAnchor.constraint(equalTo: passengerInfoView.bottomAnchor, constant: -16),
            
            backButton.topAnchor.constraint(equalTo: passengerInfoView.bottomAnchor, constant: 30),
            backButton.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            backButton.widthAnchor.constraint(equalTo: containerView.widthAnchor, multiplier: 0.4),
            backButton.heightAnchor.constraint(equalToConstant: 50),
            
            confirmButton.topAnchor.constraint(equalTo: passengerInfoView.bottomAnchor, constant: 30),
            confirmButton.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            confirmButton.widthAnchor.constraint(equalTo: containerView.widthAnchor, multiplier: 0.5),
            confirmButton.heightAnchor.constraint(equalToConstant: 50),
            confirmButton.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -30)
        ])
    }
    
    private func setupStyling() {
        contentView.backgroundColor = .systemGray6
        
        titleLabel.text = "Bilet Özeti"
        titleLabel.textColor = .white
        titleLabel.font = UIFont.boldSystemFont(ofSize: 18)
        
        closeButton.setTitle("✕", for: .normal)
        closeButton.setTitleColor(.white, for: .normal)
        closeButton.titleLabel?.font = UIFont.systemFont(ofSize: 18)
        closeButton.addTarget(self, action: #selector(closeButtonTapped), for: .touchUpInside)
        
        [tripInfoView, busInfoView, seatInfoView, priceInfoView, passengerInfoView].forEach { view in
            view.backgroundColor = .white
            view.layer.cornerRadius = 12
            view.layer.shadowColor = UIColor.black.cgColor
            view.layer.shadowOffset = CGSize(width: 0, height: 2)
            view.layer.shadowRadius = 4
            view.layer.shadowOpacity = 0.1
        }
        
        [tripInfoTitle, busInfoTitle, seatInfoTitle, priceInfoTitle, passengerInfoTitle].forEach { label in
            label.font = UIFont.boldSystemFont(ofSize: 16)
            label.textColor = .systemRed
        }
        
        [routeLabel, dateLabel, timeLabel, durationLabel, busNameLabel, seatNumbersLabel, seatCountLabel,
         pricePerSeatLabel, totalSeatsLabel, subtotalLabel, serviceFeeLabel, passengerNoticeLabel].forEach { label in
            label.font = UIFont.systemFont(ofSize: 14)
            label.textColor = .black
            label.numberOfLines = 0
        }
        
        totalPriceLabel.font = UIFont.boldSystemFont(ofSize: 18)
        totalPriceLabel.textColor = .systemRed
        
        busImageView.contentMode = .scaleAspectFit
        busImageView.backgroundColor = .systemGray6
        busImageView.layer.cornerRadius = 8
        
        backButton.setTitle("Geri", for: .normal)
        backButton.setTitleColor(.systemRed, for: .normal)
        backButton.backgroundColor = .white
        backButton.layer.cornerRadius = 25
        backButton.layer.borderWidth = 2
        backButton.layer.borderColor = UIColor.systemRed.cgColor
        backButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        
        confirmButton.setTitle("Satın Al", for: .normal)
        confirmButton.setTitleColor(.white, for: .normal)
        confirmButton.backgroundColor = .systemRed
        confirmButton.layer.cornerRadius = 25
        confirmButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        confirmButton.addTarget(self, action: #selector(confirmButtonTapped), for: .touchUpInside)
    }
    
    private func populateData() {
        tripInfoTitle.text = "Seyahat Bilgileri"
        routeLabel.text = "\(fromCity) → \(toCity)"
        dateLabel.text = "Tarih: \(travelDate)"
        timeLabel.text = "Saat: \(selectedBus.departureTime) - \(selectedBus.arrivalTime)"
        durationLabel.text = "Süre: \(selectedBus.duration)"
        
        busInfoTitle.text = "Otobüs Bilgileri"
        busNameLabel.text = selectedBus.busName
        busImageView.image = UIImage(named: selectedBus.image) ?? UIImage(systemName: "bus.fill")
        
        seatInfoTitle.text = "Koltuk Bilgileri"
        let seatNumbers = selectedSeats.map { $0.number }.joined(separator: ", ")
        seatNumbersLabel.text = "Seçilen Koltuklar: \(seatNumbers)"
        seatCountLabel.text = "Koltuk Sayısı: \(selectedSeats.count) adet"
        
        priceInfoTitle.text = "Ücret Detayları"
        pricePerSeatLabel.text = "Koltuk Ücreti: \(selectedBus.price)₺"
        totalSeatsLabel.text = "\(selectedSeats.count) x \(selectedBus.price)₺ = \(selectedSeats.count * selectedBus.price)₺"
        
        let subtotal = selectedSeats.count * selectedBus.price
        let serviceFee = Int(Double(subtotal) * 0.05)
        let total = subtotal + serviceFee
        
        subtotalLabel.text = "Ara Toplam: \(subtotal)₺"
        serviceFeeLabel.text = "Hizmet Bedeli: \(serviceFee)₺"
        totalPriceLabel.text = "TOPLAM: \(total)₺"
        
        passengerInfoTitle.text = "Yolcu Bilgileri"
        
        var passengerText = ""
        for (index, passengerInfo) in passengerInfos.enumerated() {
            passengerText += "Yolcu \(index + 1) (Koltuk \(passengerInfo.seatNumber)):\n"
            passengerText += "\(passengerInfo.firstName) \(passengerInfo.lastName)\n"
            passengerText += "TC: \(passengerInfo.tcNumber)\n"
            passengerText += "Tel: \(passengerInfo.phoneNumber)\n"
            passengerText += "E-mail: \(passengerInfo.email)\n"
            if index < passengerInfos.count - 1 {
                passengerText += "\n"
            }
        }
        
        passengerNoticeLabel.text = passengerText
    }
    
    @objc private func closeButtonTapped() {
        dismiss(animated: true)
    }
    
    @objc private func backButtonTapped() {
        dismiss(animated: true)
    }
    
    @objc private func confirmButtonTapped() {
        let alert = UIAlertController(
            title: "İyi Yolculuklar!",
            message: "Bilet alma işleminiz başarıyla tamamlandı. Keyifli yolculuklar dileriz!",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Tamam", style: .default) { _ in
            self.view.window?.rootViewController?.dismiss(animated: true)
        })
        present(alert, animated: true)
    }
}
