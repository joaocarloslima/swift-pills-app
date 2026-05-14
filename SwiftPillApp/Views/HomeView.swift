//
//  HomeView.swift
//  SwiftPillApp
//
//  Created by Joao Carlos Lima on 14/05/26.
//
import SwiftUI

struct HomeView: View {

    private let tips = SampleData.tips
    private let categories = ComponentCategory.allCases

    var todayTip: DailyTip {
        tips.first ?? DailyTip(
            title: "Boas-vindas",
            body: "Explore os componentes e aprenda SwiftUI.",
            date: Date()
        )
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppMetrics.spacingLarge) {
                dailyTipSection
                exploreSection
            }
            .padding(AppMetrics.screenPadding)
        }
        .background(Color.bgBase.ignoresSafeArea())
        .navigationTitle("SwiftPill")
    }
}

// MARK: - Sections
private extension HomeView {

    var dailyTipSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "pill.fill")
                    .foregroundStyle(Color.brandPrimary)
                Text("Pílula do dia")
                    .font(.appHeadline)
                Spacer()
                Text("HOJE")
                    .font(.appCaption)
                    .foregroundStyle(Color.textSecondary)
            }

            Text(todayTip.title)
                .font(.appHeadline)
                .foregroundStyle(.white)

            Text(todayTip.body)
                .font(.appBody)
                .foregroundStyle(.white.opacity(0.9))

            Button("Entendi! 👍") { }
                .font(.footnote.bold())
                .foregroundStyle(.white)
                .padding(.horizontal, 14)
                .padding(.vertical, 6)
                .background(.white.opacity(0.2))
                .clipShape(Capsule())
        }
        .padding(AppMetrics.cardPadding)
        .background(
            LinearGradient(
                colors: [.brandPrimary, .brandPrimary.opacity(0.7)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: AppMetrics.cornerRadius))
    }

    var exploreSection: some View {
        VStack(alignment: .leading, spacing: AppMetrics.spacing) {
            Text("Explorar")
                .font(.appTitle)

            LazyVGrid(
                columns: [GridItem(.flexible()), GridItem(.flexible())],
                spacing: AppMetrics.spacing
            ) {
                ForEach(categories) { category in
                    NavigationLink(destination: CatalogView(category: category)) {
                        CategoryCard(category: category)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

// MARK: - CategoryCard
struct CategoryCard: View {
    let category: ComponentCategory

    private var count: Int {
        SampleData.components.filter { $0.category == category }.count
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: category.icon)
                .font(.title2)
                .foregroundStyle(.brandPrimary)
            Text(category.rawValue)
                .font(.appHeadline)
                .foregroundStyle(.textPrimary)
            Text("\(count) itens")
                .font(.appCaption)
                .foregroundStyle(.textSecondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(AppMetrics.cardPadding)
        .background(Color.bgCard)
        .clipShape(RoundedRectangle(cornerRadius: AppMetrics.cornerRadius))
    }
}

#Preview {
    NavigationStack {
        HomeView()
    }
}
