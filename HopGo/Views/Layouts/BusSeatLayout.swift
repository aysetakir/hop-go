//
//  BusSeatLayout.swift
//  HopGo
//
//  Created by Ayşegül takır on 13.09.2025.
//

import UIKit


class BusSeatLayout: UICollectionViewLayout {
    
    private var layoutAttributesArray: [UICollectionViewLayoutAttributes] = []
    private var contentSize: CGSize = .zero
    
    override func prepare() {
        super.prepare()
        
        guard let collectionView = collectionView else { return }
        
        layoutAttributesArray.removeAll()
        
        let seatWidth: CGFloat = 50
        let seatHeight: CGFloat = 45
        let rowSpacing: CGFloat = 12
        let seatSpacing: CGFloat = 8
        let corridorWidth: CGFloat = 30
        
        let totalWidth = collectionView.bounds.width
        let startX = (totalWidth - (2 * seatWidth + seatSpacing + corridorWidth + seatWidth)) / 2
        
        let numberOfRows = 15
        let seatsPerRow = 3
        
        for row in 0..<numberOfRows {
            for seatInRow in 0..<seatsPerRow {
                let indexPath = IndexPath(item: row * seatsPerRow + seatInRow, section: 0)
                let attributes = UICollectionViewLayoutAttributes(forCellWith: indexPath)
                
                var x: CGFloat = startX
                let y: CGFloat = CGFloat(row) * (seatHeight + rowSpacing) + 20
                
                switch seatInRow {
                case 0:
                    x = startX
                case 1:
                    x = startX + seatWidth + seatSpacing
                case 2:
                    x = startX + 2 * seatWidth + seatSpacing + corridorWidth
                default:
                    break
                }
                
                attributes.frame = CGRect(x: x, y: y, width: seatWidth, height: seatHeight)
                layoutAttributesArray.append(attributes)
            }
        }
        
        let maxY = CGFloat(numberOfRows) * (seatHeight + rowSpacing) + 40
        contentSize = CGSize(width: totalWidth, height: maxY)
    }
    
    override var collectionViewContentSize: CGSize {
        return contentSize
    }
    
    override func layoutAttributesForElements(in rect: CGRect) -> [UICollectionViewLayoutAttributes]? {
        return layoutAttributesArray.filter { $0.frame.intersects(rect) }
    }
    
    override func layoutAttributesForItem(at indexPath: IndexPath) -> UICollectionViewLayoutAttributes? {
        return layoutAttributesArray[safe: indexPath.item]
    }
}

class SeatCollectionViewCell: UICollectionViewCell {
    
    private let seatButton = UIButton(type: .custom)
    private let seatNumberLabel = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupCell()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupCell() {
        contentView.addSubview(seatButton)
        seatButton.addSubview(seatNumberLabel)
        
        seatButton.translatesAutoresizingMaskIntoConstraints = false
        seatNumberLabel.translatesAutoresizingMaskIntoConstraints = false
        
        seatNumberLabel.font = UIFont.systemFont(ofSize: 12, weight: .medium)
        seatNumberLabel.textAlignment = .center
        seatNumberLabel.textColor = .white
        
        seatButton.isUserInteractionEnabled = false
        
        NSLayoutConstraint.activate([
            seatButton.topAnchor.constraint(equalTo: contentView.topAnchor),
            seatButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            seatButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            seatButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            seatNumberLabel.centerXAnchor.constraint(equalTo: seatButton.centerXAnchor),
            seatNumberLabel.centerYAnchor.constraint(equalTo: seatButton.centerYAnchor)
        ])
    }
    
    func configure(with seat: Seat) {
        seatNumberLabel.text = seat.number
        seatButton.layer.cornerRadius = 8
        seatButton.layer.borderWidth = 1
        
        switch seat.status {
        case .available:
            seatButton.backgroundColor = .systemBlue
            seatButton.layer.borderColor = UIColor.systemBlue.cgColor
            seatNumberLabel.textColor = .white
        case .occupied:
            seatButton.backgroundColor = .systemGray
            seatButton.layer.borderColor = UIColor.systemGray.cgColor
            seatNumberLabel.textColor = .white
        case .selected:
            seatButton.backgroundColor = .systemRed
            seatButton.layer.borderColor = UIColor.systemRed.cgColor
            seatNumberLabel.textColor = .white
        }
    }
}

extension Array {
    subscript(safe index: Index) -> Element? {
        return indices.contains(index) ? self[index] : nil
    }
}
