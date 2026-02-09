import SwiftUI

struct GradientBackground: View {
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        LinearGradient(
            colors: colorScheme == .dark ? [
                Color(uiColor: .systemGray6),
                Color(uiColor: .systemGray5),
                Color(uiColor: .black)
            ] : [
                Color("Cream"),
                Color("Mist"),
                Color("Blush")
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }
}

struct ExpenseRowView: View {
    let expense: Expense

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(Color(expense.category.tint).opacity(0.15))
                    .frame(width: 44, height: 44)
                Image(systemName: expense.category.icon)
                    .foregroundStyle(Color(expense.category.tint))
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(expense.title)
                    .font(.system(.headline, design: .rounded))

                Text(expense.date, style: .date)
                    .font(.system(.caption, design: .rounded))
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text("-$\(expense.amount, format: .number.precision(.fractionLength(2)))")
                .font(.system(.headline, design: .rounded))
        }
        .padding(14)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 6)
    }
}
