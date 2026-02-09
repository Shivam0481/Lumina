import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var store: ExpenseStore
    @AppStorage("notificationsEnabled") private var notificationsEnabled = true
    @AppStorage("weekendSummary") private var weekendSummary = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Preferences")
                        .font(.system(size: 28, weight: .bold, design: .rounded))

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Monthly budget")
                            .font(.system(.headline, design: .rounded))
                        Text("$\(store.budget, format: .number.precision(.fractionLength(0)))")
                            .font(.system(.title3, design: .rounded).weight(.semibold))
                        Slider(value: $store.budget, in: 200...5000, step: 50)
                            .tint(.black)
                    }
                    .padding(16)
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                    .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 6)

                    VStack(alignment: .leading, spacing: 12) {
                        Toggle("Spending alerts", isOn: $notificationsEnabled)
                        Toggle("Weekend summary", isOn: $weekendSummary)
                    }
                    .font(.system(.body, design: .rounded))
                    .padding(16)
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                    .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 6)
                }
                .padding(20)
            }
            .background(GradientBackground())
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}
