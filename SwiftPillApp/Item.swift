//
//  Item.swift
//  SwiftPillApp
//
//  Created by Joao Carlos Lima on 14/05/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
