//
//  Seat.swift
//  HopGo
//
//  Created by Ayşegül takır on 15.09.2025.
//

import Foundation

enum SeatStatus {
    case available
    case occupied
    case selected
}

struct Seat {
    let number: String
    var status: SeatStatus
    let row: Int
    let position: Int
}
