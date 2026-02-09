import SwiftUI

struct AllExpensesView: View {
    @EnvironmentObject private var store: ExpenseStore
    @Environment(\.dismiss) private var dismiss
    @State private var searchText = ""
    @State private var selectedExpense: Expense?

    var body: some View {
        List {
            ForEach(filteredExpenses) { expense in
                Button {
                    selectedExpense = expense
                } label: {
                    ExpenseRowView(expense: expense)
                }
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
                .listRowInsets(EdgeInsets(top: 6, leading: 20, bottom: 6, trailing: 20))
            }
            .onDelete(perform: store.delete)
        }
        .listStyle(.plain)
        .background(GradientBackground())
        .navigationTitle("All Expenses")
        .navigationBarTitleDisplayMode(.large)
        .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always))
        .sheet(item: $selectedExpense) { expense in
            EditExpenseView(expense: expense)
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Done") { dismiss() }
            }
        }
    }
    
    private var filteredExpenses: [Expense] {
        if searchText.isEmpty {
            return store.expenses
        } else {
            return store.expenses.filter {
                $0.title.localizedCaseInsensitiveContains(searchText) ||
                $0.category.rawValue.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
}
