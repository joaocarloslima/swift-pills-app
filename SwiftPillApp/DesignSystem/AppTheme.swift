//
//  AppTheme.swift
//  SwiftPillApp
//
//  Created by Joao Carlos Lima on 14/05/26.
//

import SwiftUI

// MARK: - Typography
extension Font {
    static let appLargeTitle  = Font.largeTitle.bold()
    static let appTitle       = Font.title2.bold()
    static let appHeadline    = Font.headline
    static let appBody        = Font.body
    static let appCaption     = Font.caption
}

// MARK: - Metrics
enum AppMetrics {
    static let cornerRadius: CGFloat    = 14
    static let cardPadding: CGFloat     = 16
    static let screenPadding: CGFloat   = 16
    static let spacing: CGFloat         = 12
    static let spacingLarge: CGFloat    = 24
}
