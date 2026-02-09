import SwiftUI

struct EditExpenseView: View {
    @EnvironmentObject private var store: ExpenseStore
    @Environment(\.dismiss) private var dismiss
    
    let expense: Expense
    
    @State private var title: String
    @State private var amount: String
    @State private var date: Date
    @State private var category: ExpenseCategory
    @State private var note: String
    
    init(expense: Expense) {
        self.expense = expense
        _title = State(initialValue: expense.title)
        _amount = State(initialValue: String(format: "%.2f", expense.amount))
        _date = State(initialValue: expense.date)
        _category = State(initialValue: expense.category)
        _note = State(initialValue: expense.note)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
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

                    Button(action: updateExpense) {
                        Text("Update expense")
                            .font(.system(.headline, design: .rounded))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(Color.primary, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                            .foregroundStyle(Color(uiColor: .systemBackground))
                    }
                    .disabled(!canSave)
                    .opacity(canSave ? 1 : 0.5)
                    
                    Button(action: deleteExpense) {
                         Text("Delete expense")
                             .font(.system(.headline, design: .rounded))
                             .foregroundStyle(.red)
                     }
                     .padding(.top, 8)
                }
                .padding(20)
            }
            .scrollDismissesKeyboard(.interactively)
            .background(Color(uiColor: .systemGroupedBackground)) // Slightly different background to distinguish
            .navigationTitle("Edit Expense")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }

    private var canSave: Bool {
        guard !title.trimmingCharacters(in: .whitespaces).isEmpty else { return false }
        return Double(amount.replacingOccurrences(of: ",", with: ".")) ?? 0 > 0
    }

    private func updateExpense() {
        let parsedAmount = Double(amount.replacingOccurrences(of: ",", with: ".")) ?? 0
        var updatedExpense = expense
        updatedExpense.title = title
        updatedExpense.amount = parsedAmount
        updatedExpense.date = date
        updatedExpense.category = category
        updatedExpense.note = note
        
        store.update(expense: updatedExpense)
        dismiss()
    }
    
    private func deleteExpense() {
        store.delete(id: expense.id)
        dismiss()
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
        .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 4)
    }
}
