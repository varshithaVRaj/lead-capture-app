//
//  FieldConfig.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import Foundation

enum FieldSpan: Equatable, Sendable {
    case half   // shares a row in the two-column layout
    case full   // takes the whole row
}

enum FieldKeyboard: Equatable, Sendable {
    case standard
    case phone
}

struct FieldConfig: Identifiable, Equatable, Sendable {

    let name: String
    let type: FieldType
    let label: String
    let placeholder: String
    let validations: [FieldValidationRule]
    let options: [String]
    let visibilityCondition: FieldVisibilityCondition?
    var span: FieldSpan = .half
    var keyboard: FieldKeyboard = .standard
    var hint: String? = nil

    var id: String {
        name
    }
}

extension FieldConfig {
    /// The single definition of "is this field visible for these values?"
    func isVisible(in values: LeadFormValues) -> Bool {
        guard let condition = visibilityCondition else { return true }
        return values.value(for: condition.fieldName) == condition.expectedValue
    }
}

// MARK: - Field Visibility Condition

struct FieldVisibilityCondition: Equatable, Sendable {

    let fieldName: String
    let expectedValue: String
}
