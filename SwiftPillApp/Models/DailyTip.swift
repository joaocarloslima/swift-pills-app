//
//  DailyTip.swift
//  SwiftPillApp
//
//  Created by Joao Carlos Lima on 14/05/26.
//

import Foundation

struct DailyTip: Identifiable {
    let id: UUID = UUID()
    let title: String
    let body: String
    let date: Date
}
