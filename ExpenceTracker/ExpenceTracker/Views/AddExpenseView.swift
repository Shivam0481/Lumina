import SwiftUI

struct AddExpenseView: View {
    @EnvironmentObject private var store: ExpenseStore
    @State private var title = ""
    @State private var amount = ""
    @State private var date = Date()
    @State private var category: ExpenseCategory = .food
    @State private var note = ""
    @State private var showSaved = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    Text("Add a new expense")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .frame(maxWidth: .infinity, alignment: .leading)

                    VStack(spacing: 16) {
                        FieldCard(title: "Title") {
                            TextField("Coffee, rent, groceries...", text: $title)
                                .textInputAutocapitalization(.words)
                        }

                        FieldCard(title: "Amount") {
                            TextField("0.00", text: $amount)
                                .keyboardType(.decimalPad)
                        }

                        FieldCard(title: "Date") {
                            DatePicker("", selection: $date, displayedComponents: .date)
                                .datePickerStyle(.compact)
                        }

                        FieldCard(title: "Category") {
                            Picker("Category", selection: $category) {
                                ForEach(ExpenseCategory.allCases) { category in
                                    Label(category.rawValue, systemImage: category.icon)
                                        .tag(category)
                                }
                            }
                            .pickerStyle(.menu)
                        }

                        FieldCard(title: "Note") {
                            TextField("Optional", text: $note, axis: .vertical)
                                .lineLimit(3)
                        }
                    }

                    Button(action: saveExpense) {
                        Text("Save expense")
                            .font(.system(.headline, design: .rounded))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(Color.primary, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                            .foregroundStyle(Color.gray) // Inverted for button usually, checking below
                    }
                    .disabled(!canSave)
                    .opacity(canSave ? 1 : 0.5)
                }
                .padding(20)
            }
            .scrollDismissesKeyboard(.interactively)
            .background(GradientBackground())
            .toolbar(.hidden, for: .navigationBar)
            .overlay(alignment: .bottom) {
                if showSaved {
                    Text("Saved to your tracker")
                        .font(.system(.subheadline, design: .rounded))
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(.regularMaterial, in: Capsule())
                        .shadow(color: .black.opacity(0.12), radius: 10, x: 0, y: 6)
                        .padding(.bottom, 20)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
        }
    }

    private var canSave: Bool {
        guard !title.trimmingCharacters(in: .whitespaces).isEmpty else { return false }
        return Double(amount.replacingOccurrences(of: ",", with: ".")) ?? 0 > 0
    }

    private func saveExpense() {
        let parsedAmount = Double(amount.replacingOccurrences(of: ",", with: ".")) ?? 0
        let newExpense = Expense(title: title, amount: parsedAmount, date: date, category: category, note: note)
        store.add(expense: newExpense)
        title = ""
        amount = ""
        note = ""
        date = Date()
        category = .food
        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
            showSaved = true
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) {
            withAnimation(.easeOut(duration: 0.3)) {
                showSaved = false
            }
        }
    }
}

private struct FieldCard<Content: View>: View {
    let title: String
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(.caption, design: .rounded))
                .foregroundStyle(.secondary)
            content
                .font(.system(.body, design: .rounded))
                .padding(12)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
        .padding(14)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 6)
    }
}
