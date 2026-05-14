//
//  Component.swift
//  SwiftPillApp
//
//  Created by Joao Carlos Lima on 14/05/26.
//
import Foundation

struct Component: Identifiable {
    let id: UUID = UUID()
    let name: String
    let description: String
    let category: ComponentCategory
    let icon: String
    let variants: [ComponentVariant]
}
