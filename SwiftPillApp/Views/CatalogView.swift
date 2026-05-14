//
//  CatalogView.swift
//  SwiftPillApp
//
//  Created by Joao Carlos Lima on 14/05/26.
//
import SwiftUI

struct CatalogView: View {
    let category: ComponentCategory

    @State private var searchText = ""

    private var filtered: [Component] {
        let all = SampleData.components.filter { $0.category == category }
        if searchText.isEmpty { return all }
        return all.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppMetrics.spacing) {
                if filtered.isEmpty {
                    emptyState
                } else {
                    ForEach(filtered) { component in
                        NavigationLink(destination: ComponentDetailView(component: component)) {
                            ComponentRow(component: component)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(AppMetrics.screenPadding)
        }
        .background(Color.bgBase.ignoresSafeArea())
        .navigationTitle(category.rawValue)
        .searchable(text: $searchText, prompt: "Buscar componente")
    }
}

// MARK: - Subviews
private extension CatalogView {

    var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .font(.largeTitle)
                .foregroundStyle(.textSecondary)
            Text("Nenhum componente encontrado")
                .font(.appHeadline)
                .foregroundStyle(.textSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 60)
    }
}

// MARK: - ComponentRow
struct ComponentRow: View {
    let component: Component

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: component.icon)
                .font(.title3)
                .foregroundStyle(.brandPrimary)
                .frame(width: 36, height: 36)
                .background(Color.brandPrimary.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 4) {
                Text(component.name)
                    .font(.appHeadline)
                    .foregroundStyle(.textPrimary)
                Text(component.description)
                    .font(.appCaption)
                    .foregroundStyle(.textSecondary)
                    .lineLimit(2)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundStyle(.textSecondary)
        }
        .padding(AppMetrics.cardPadding)
        .background(Color.bgCard)
        .clipShape(RoundedRectangle(cornerRadius: AppMetrics.cornerRadius))
    }
}

#Preview {
    NavigationStack {
        CatalogView(category: .basic)
    }
}
