//
//  BusTableViewCell.swift
//  HopGo
//
//  Created by Ayşegül takır on 13.09.2025.
//

import UIKit

class BusTableViewCell: UITableViewCell {
    
    private let containerView = UIView()
    private let busImageView = UIImageView()
    private let busNameLabel = UILabel()
    private let timeLabel = UILabel()
    private let durationLabel = UILabel()
    private let priceLabel = UILabel()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupCell()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupCell() {
        selectionStyle = .none
        backgroundColor = .clear
        
        contentView.addSubview(containerView)
        containerView.addSubview(busImageView)
        containerView.addSubview(busNameLabel)
        containerView.addSubview(timeLabel)
        containerView.addSubview(durationLabel)
        containerView.addSubview(priceLabel)
        
        [containerView, busImageView, busNameLabel, timeLabel, durationLabel, priceLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        containerView.backgroundColor = .white
        containerView.layer.cornerRadius = 12
        containerView.layer.shadowColor = UIColor.black.cgColor
        containerView.layer.shadowOffset = CGSize(width: 0, height: 2)
        containerView.layer.shadowRadius = 4
        containerView.layer.shadowOpacity = 0.1
        
        busImageView.contentMode = .scaleAspectFit
        busImageView.layer.cornerRadius = 8
        
        busNameLabel.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        busNameLabel.textColor = .black
        
        timeLabel.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        timeLabel.textColor = .systemBlue
        
        durationLabel.font = UIFont.systemFont(ofSize: 12, weight: .medium)
        durationLabel.textColor = .systemGray
        
        priceLabel.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        priceLabel.textColor = .systemRed
        
        setupConstraints()
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            busImageView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 12),
            busImageView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            busImageView.widthAnchor.constraint(equalToConstant: 60),
            busImageView.heightAnchor.constraint(equalToConstant: 40),
            
            busNameLabel.leadingAnchor.constraint(equalTo: busImageView.trailingAnchor, constant: 12),
            busNameLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 12),
            busNameLabel.trailingAnchor.constraint(equalTo: priceLabel.leadingAnchor, constant: -12),
            
            timeLabel.leadingAnchor.constraint(equalTo: busNameLabel.leadingAnchor),
            timeLabel.topAnchor.constraint(equalTo: busNameLabel.bottomAnchor, constant: 4),
            
            durationLabel.leadingAnchor.constraint(equalTo: busNameLabel.leadingAnchor),
            durationLabel.topAnchor.constraint(equalTo: timeLabel.bottomAnchor, constant: 4),
            
            priceLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -12),
            priceLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor)
        ])
    }
    
    func configure(with bus: Bus) {
        busNameLabel.text = bus.busName
        timeLabel.text = "\(bus.departureTime) → \(bus.arrivalTime)"
        durationLabel.text = bus.duration
        priceLabel.text = "\(bus.price)₺"
        
        busImageView.image = UIImage(named: bus.image)
        
        if busImageView.image == nil {
            busImageView.image = UIImage(systemName: "bus.fill")
            busImageView.tintColor = .systemGray
        }
    }
}
