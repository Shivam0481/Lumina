import Foundation
import SwiftUI

final class ExpenseStore: ObservableObject {
    @Published private(set) var expenses: [Expense] = []
    @Published var budget: Double {
        didSet {
            saveBudget()
        }
    }

    private let expensesKey = "expenses.json"
    private let budgetKey = "budget_key"

    init() {
        self.budget = UserDefaults.standard.double(forKey: budgetKey)
        if self.budget == 0 { self.budget = 1200 } // Default budget if not set
        loadExpenses()
    }

    var totalThisMonth: Double {
        let month = Calendar.current.component(.month, from: Date())
        let year = Calendar.current.component(.year, from: Date())
        return expenses
            .filter { Calendar.current.component(.month, from: $0.date) == month && Calendar.current.component(.year, from: $0.date) == year }
            .reduce(0) { $0 + $1.amount }
    }

    var remainingBudget: Double {
        max(budget - totalThisMonth, 0)
    }

    func add(expense: Expense) {
        expenses.insert(expense, at: 0)
        saveExpenses()
    }

    func delete(at offsets: IndexSet) {
        expenses.remove(atOffsets: offsets)
        saveExpenses()
    }
    
    func delete(id: UUID) {
        if let index = expenses.firstIndex(where: { $0.id == id }) {
            expenses.remove(at: index)
            saveExpenses()
        }
    }
    
    func update(expense: Expense) {
         if let index = expenses.firstIndex(where: { $0.id == expense.id }) {
             expenses[index] = expense
             saveExpenses()
         }
    }

    func expensesByCategory(in range: DateInterval) -> [ExpenseCategory: Double] {
        var totals: [ExpenseCategory: Double] = [:]
        for expense in expenses where range.contains(expense.date) {
            totals[expense.category, default: 0] += expense.amount
        }
        return totals
    }


    // MARK: - Persistence
    
    private func getDocumentsDirectory() -> URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
    
    private func expensesFileURL() -> URL {
        getDocumentsDirectory().appendingPathComponent(expensesKey)
    }

    private func saveExpenses() {
        do {
            let data = try JSONEncoder().encode(expenses)
            try data.write(to: expensesFileURL())
        } catch {
            print("Failed to save expenses: \(error.localizedDescription)")
        }
    }
    
    private func loadExpenses() {
        let url = expensesFileURL()
        do {
            let data = try Data(contentsOf: url)
            expenses = try JSONDecoder().decode([Expense].self, from: data)
        } catch {
            print("Failed to load expenses (might be first launch): \(error.localizedDescription)")
            // expenses is already []
        }
    }
    
    private func saveBudget() {
        UserDefaults.standard.set(budget, forKey: budgetKey)
    }
}

extension ExpenseStore {
    static var sample: [Expense] {
        // Keep for previews if needed, but not used in main app init content anymore
        let now = Date()
        return [
            Expense(title: "Coffee & croissant", amount: 8.40, date: now, category: .food),
            Expense(title: "Metro pass", amount: 32.00, date: now.addingTimeInterval(-86400), category: .travel),
            Expense(title: "Streaming", amount: 12.99, date: now.addingTimeInterval(-172800), category: .subscriptions),
            Expense(title: "Groceries", amount: 64.20, date: now.addingTimeInterval(-259200), category: .food)
        ]
    }
}
