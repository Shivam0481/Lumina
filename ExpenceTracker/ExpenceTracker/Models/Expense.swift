import Foundation

enum ExpenseCategory: String, CaseIterable, Identifiable, Codable {
    case food = "Food"
    case travel = "Travel"
    case bills = "Bills"
    case shopping = "Shopping"
    case health = "Health"
    case subscriptions = "Subscriptions"
    case other = "Other"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .food: return "fork.knife"
        case .travel: return "airplane"
        case .bills: return "bolt.fill"
        case .shopping: return "bag.fill"
        case .health: return "cross.case.fill"
        case .subscriptions: return "creditcard.fill"
        case .other: return "sparkles"
        }
    }

    var tint: String {
        switch self {
        case .food: return "mint"
        case .travel: return "blue"
        case .bills: return "orange"
        case .shopping: return "pink"
        case .health: return "red"
        case .subscriptions: return "purple"
        case .other: return "gray"
        }
    }
}

struct Expense: Identifiable, Hashable, Codable {
    let id: UUID
    var title: String
    var amount: Double
    var date: Date
    var category: ExpenseCategory
    var note: String

    init(id: UUID = UUID(), title: String, amount: Double, date: Date, category: ExpenseCategory, note: String = "") {
        self.id = id
        self.title = title
        self.amount = amount
        self.date = date
        self.category = category
        self.note = note
    }
}
