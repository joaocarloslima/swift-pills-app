//
//  ComponentCategory.swift
//  SwiftPillApp
//
//  Created by Joao Carlos Lima on 14/05/26.
//

import Foundation

enum ComponentCategory: String, CaseIterable, Identifiable {
    case basic      = "Básicos"
    case layout     = "Layout"
    case navigation = "Navegação"
    case forms      = "Formulários"
    case animation  = "Animações"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .basic:      return "square.grid.2x2"
        case .layout:     return "rectangle.3.group"
        case .navigation: return "arrow.right.circle"
        case .forms:      return "list.clipboard"
        case .animation:  return "sparkles"
        }
    }
}
