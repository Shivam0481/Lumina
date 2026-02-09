import SwiftUI
import Charts

struct InsightsView: View {
    @EnvironmentObject private var store: ExpenseStore

    private var weekInterval: DateInterval {
        let calendar = Calendar.current
        let start = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: Date())) ?? Date()
        let end = calendar.date(byAdding: .day, value: 7, to: start) ?? Date()
        return DateInterval(start: start, end: end)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    Text("Spending insights")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .frame(maxWidth: .infinity, alignment: .leading)

                    SummaryRow()

                    ChartCard(totals: store.expensesByCategory(in: weekInterval))

                    TrendCard()
                }
                .padding(20)
            }
            .background(GradientBackground())
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}

private struct SummaryRow: View {
    @EnvironmentObject private var store: ExpenseStore

    var body: some View {
        HStack(spacing: 12) {
            SummaryCard(title: "This month", value: store.totalThisMonth)
            SummaryCard(title: "Remaining", value: store.remainingBudget)
        }
    }
}

private struct SummaryCard: View {
    let title: String
    let value: Double

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(.caption, design: .rounded))
                .foregroundStyle(.secondary)
            Text("$\(value, format: .number.precision(.fractionLength(0)))")
                .font(.system(.title3, design: .rounded).weight(.semibold))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 6)
    }
}

private struct ChartCard: View {
    let totals: [ExpenseCategory: Double]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("This week by category")
                .font(.system(.headline, design: .rounded))

            Chart {
                ForEach(Array(totals.keys), id: \.self) { category in
                    let value = totals[category] ?? 0
                    BarMark(
                        x: .value("Amount", value),
                        y: .value("Category", category.rawValue)
                    )
                    .foregroundStyle(Color(category.tint))
                    .cornerRadius(6)
                }
            }
            .frame(height: 220)
        }
        .padding(16)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .shadow(color: .black.opacity(0.1), radius: 16, x: 0, y: 8)
    }
}

private struct TrendCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Habit spotlight")
                .font(.system(.headline, design: .rounded))

            Text("You are spending 12% less on subscriptions this month. Keep it up.")
                .font(.system(.body, design: .rounded))
                .foregroundStyle(.secondary)

            HStack(spacing: 12) {
                Label("Smart alerts", systemImage: "bell.badge.fill")
                Spacer()
                Text("Enabled")
                    .foregroundStyle(.secondary)
            }
            .font(.system(.caption, design: .rounded))
        }
        .padding(16)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 6)
    }
}
