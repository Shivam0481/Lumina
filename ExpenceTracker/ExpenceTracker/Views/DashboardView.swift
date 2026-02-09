import SwiftUI

struct DashboardView: View {
    @EnvironmentObject private var store: ExpenseStore

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    HeaderView()

                    BudgetCardView()

                    CategoryStripView()

                    RecentSectionView()
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 24)
            }
            .background(GradientBackground())
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}

private struct HeaderView: View {
    var body: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 6) {
                Text("Welcome back")
                    .font(.system(.subheadline, design: .rounded))
                    .foregroundStyle(.secondary)

                Text("Your spending")
                    .font(.system(size: 34, weight: .bold, design: .rounded))
                    .foregroundStyle(.primary)
            }

            Spacer()

            Image(systemName: "person.circle.fill")
                .font(.system(size: 40))
                .foregroundStyle(.black)
                .padding(8)
                .background(.white, in: Circle())
                .shadow(color: .black.opacity(0.12), radius: 10, x: 0, y: 6)
        }
        .padding(.top, 12)
    }
}

private struct BudgetCardView: View {
    @EnvironmentObject private var store: ExpenseStore

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Monthly budget")
                    .font(.system(.headline, design: .rounded))
                Spacer()
                Text("$\(store.budget, format: .number.precision(.fractionLength(0)))")
                    .font(.system(.subheadline, design: .rounded))
                    .foregroundStyle(.secondary)
            }

            Text("$\(store.totalThisMonth, format: .number.precision(.fractionLength(2)))")
                .font(.system(size: 32, weight: .bold, design: .rounded))

            ProgressView(value: store.totalThisMonth, total: max(store.budget, 1))
                .tint(.black)

            HStack {
                Text("Remaining")
                    .font(.system(.caption, design: .rounded))
                    .foregroundStyle(.secondary)
                Spacer()
                Text("$\(store.remainingBudget, format: .number.precision(.fractionLength(2)))")
                    .font(.system(.caption, design: .rounded))
            }
        }
        .padding(18)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(.white.opacity(0.35), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.12), radius: 16, x: 0, y: 10)
    }
}

private struct CategoryStripView: View {
    @EnvironmentObject private var store: ExpenseStore

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Top categories")
                .font(.system(.headline, design: .rounded))

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(ExpenseCategory.allCases) { category in
                        let total = store.expenses.filter { $0.category == category }.reduce(0) { $0 + $1.amount }
                        CategoryPillView(category: category, total: total)
                    }
                }
            }
        }
    }
}

private struct CategoryPillView: View {
    let category: ExpenseCategory
    let total: Double

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: category.icon)
                .foregroundStyle(Color(category.tint))
            VStack(alignment: .leading, spacing: 2) {
                Text(category.rawValue)
                    .font(.system(.caption, design: .rounded))
                    .foregroundStyle(.secondary)
                Text("$\(total, format: .number.precision(.fractionLength(0)))")
                    .font(.system(.callout, design: .rounded).weight(.semibold))
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(.regularMaterial, in: Capsule())
        .shadow(color: .black.opacity(0.08), radius: 10, x: 0, y: 6)
    }
}

private struct RecentSectionView: View {
    @EnvironmentObject private var store: ExpenseStore

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Recent activity")
                    .font(.system(.headline, design: .rounded))
                Spacer()
                NavigationLink {
                    AllExpensesView()
                } label: {
                    Text("See all")
                        .font(.system(.caption, design: .rounded))
                        .foregroundStyle(.secondary)
                }
            }

            VStack(spacing: 12) {
                ForEach(store.expenses.prefix(5)) { expense in
                    ExpenseRowView(expense: expense)
                }
            }
        }
    }
}
