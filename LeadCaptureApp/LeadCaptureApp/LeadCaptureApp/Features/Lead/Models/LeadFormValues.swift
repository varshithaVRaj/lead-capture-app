
import Foundation

enum FieldValue: Equatable, Sendable {
    case text(String)
    case checkbox(Bool)
}

struct LeadFormValues: Equatable, Sendable {

    private(set) var values: [String: FieldValue] = [:]

    func value(for fieldName: String) -> String {
        guard case let .text(value) = values[fieldName] else {
            return ""
        }

        return value
    }

    func checkboxValue(for fieldName: String) -> Bool {
        guard case let .checkbox(value) = values[fieldName] else {
            return false
        }

        return value
    }

    mutating func updateText(
        fieldName: String,
        value: String
    ) {
        values[fieldName] = .text(value)
    }

    mutating func updateCheckbox(
        fieldName: String,
        value: Bool
    ) {
        values[fieldName] = .checkbox(value)
    }
}
