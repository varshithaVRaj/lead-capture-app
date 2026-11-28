//
//  LeadFormValidator.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import Foundation

struct LeadFormValidator: FormValidating {

    // MARK: - Main validation (pure: config + values in, errors out)

    func validate(
        config: LeadFormConfig,
        values: LeadFormValues
    ) -> [String: String] {

        var errors: [String: String] = [:]

        for field in config.fields where field.isVisible(in: values) {
            for rule in field.validations {
                if let error = validate(rule, field: field, values: values) {
                    errors[field.name] = error
                    break   // first failing rule wins
                }
            }
        }

        return errors
    }

    // MARK: - Single rule

    private func validate(
        _ rule: FieldValidationRule,
        field: FieldConfig,
        values: LeadFormValues
    ) -> String? {

        let text = values.value(for: field.name)
            .trimmingCharacters(in: .whitespacesAndNewlines)

        switch rule {

        case .required:
            if field.type == .checkbox {
                return values.checkboxValue(for: field.name)
                    ? nil
                    : "\(field.label) must be accepted"
            }
            return text.isEmpty ? "\(field.label) is required" : nil

        case .validEmail:
            if text.isEmpty { return nil }   // emptiness is the `required` rule's job
            let pattern = #"^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
            return text.range(of: pattern, options: .regularExpression) == nil
                ? "Please enter a valid email address"
                : nil

        case .exactDigitCount(let count):
            if text.isEmpty { return nil }
            let isValid = text.count == count
                && text.allSatisfy { $0.isASCII && $0.isNumber }
            return isValid
                ? nil
                : "\(field.label) must contain exactly \(count) digits"

        case .maxLength(let maximum):
            return text.count <= maximum
                ? nil
                : "\(field.label) cannot exceed \(maximum) characters"
        }
    }
}
