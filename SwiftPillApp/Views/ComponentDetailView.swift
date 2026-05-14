//
//  ComponentDetailView.swift
//  SwiftPillApp
//
//  Created by Joao Carlos Lima on 14/05/26.
//

import SwiftUI

struct ComponentDetailView: View {
    let component: Component

    var body: some View {
        Text(component.name)
            .navigationTitle(component.name)
    }
}

#Preview {
    NavigationStack {
        ComponentDetailView(component: SampleData.components[0])
    }
}
