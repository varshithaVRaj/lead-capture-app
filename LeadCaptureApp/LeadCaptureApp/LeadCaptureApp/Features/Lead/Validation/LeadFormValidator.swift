//
//  LeadFormValidator.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import Foundation

struct LeadFormValidator: FormValidating {

    // MARK: - Main Validation Function

    func validate(
        config: LeadFormConfig,
        values: LeadFormValues
    ) -> [String: String] {

        var errors: [String: String] = [:]

        for field in config.fields {

            // Check conditional visibility
            if let condition = field.visibilityCondition {

                let actualValue = values.value(
                    for: condition.fieldName
                )

                guard actualValue == condition.expectedValue else {
                    continue
                }
            }

            // Validate each rule
            for rule in field.validations {

                if let error = validateRule(
                    rule,
                    field: field,
                    values: values
                ) {
                    errors[field.name] = error
                    break
                }
            }
        }

        return errors
    }

    // MARK: - Individual Rule Validation

    private func validateRule(
        _ rule: FieldValidationRule,
        field: FieldConfig,
        values: LeadFormValues
    ) -> String? {

        let textValue = values.value(for: field.name)

        switch rule {

        case .required:

            if field.type == .checkbox {
                return values.checkboxValue(for: field.name)
                    ? nil
                    : "\(field.label) must be accepted"
            }

            return textValue.trimmingCharacters(
                in: .whitespacesAndNewlines
            ).isEmpty
                ? "\(field.label) is required"
                : nil

        case .validEmail:

            let emailPattern =
                #"^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#

            return textValue.range(
                of: emailPattern,
                options: .regularExpression
            ) == nil
                ? "Please enter a valid email address"
                : nil

        case .exactDigitCount(let count):

            let isValid = textValue.count == count &&
                textValue.allSatisfy(\.isNumber)

            return isValid
                ? nil
                : "Phone must contain exactly \(count) digits"

        case .maxLength(let maximum):

            return textValue.count <= maximum
                ? nil
                : "\(field.label) cannot exceed \(maximum) characters"
        }
    }
}
