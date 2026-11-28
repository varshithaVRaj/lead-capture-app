//
//  LeadFormViewModel.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import Foundation
import Combine

@MainActor
final class LeadFormViewModel: ObservableObject {

    // MARK: - Dependencies

    private let validator: any FormValidating
    let formConfig: LeadFormConfig

    // MARK: - State

    @Published private(set) var formValues = LeadFormValues()
    @Published private(set) var errors: [String: String] = [:]
    @Published private(set) var submission: LeadSubmission?

    // MARK: - Init

    init(
        config: LeadFormConfig = LeadFormBuilder.makeLeadForm(),
        validator: any FormValidating = LeadFormValidator()
    ) {
        self.formConfig = config
        self.validator = validator
    }

    // MARK: - Updates

    func updateText(fieldName: String, value: String) {
        formValues.updateText(fieldName: fieldName, value: value)
        errors[fieldName] = nil
        submission = nil
        clearErrorsForHiddenFields()

        // Selects have no "blur", so validate as soon as a choice is made.
        if config(named: fieldName)?.type == .select {
            validateField(fieldName: fieldName)
        }
    }

    func updateCheckbox(fieldName: String, value: Bool) {
        formValues.updateCheckbox(fieldName: fieldName, value: value)
        errors[fieldName] = nil
        submission = nil
        validateField(fieldName: fieldName)
    }

    // MARK: - Visibility

    func isFieldVisible(_ field: FieldConfig) -> Bool {
        guard let condition = field.visibilityCondition else { return true }
        return formValues.value(for: condition.fieldName) == condition.expectedValue
    }

    // MARK: - Validation

    /// Called when a field loses focus.
    func validateField(fieldName: String) {
        let all = validator.validate(config: formConfig, values: formValues)
        errors[fieldName] = all[fieldName]
    }

    // MARK: - Submit / Reset

    @discardableResult
    func submitForm() -> Bool {
        let all = validator.validate(config: formConfig, values: formValues)
        errors = all

        guard all.isEmpty else {
            submission = nil
            return false
        }

        submission = makeSubmission()
        return true
    }

    func resetForm() {
        formValues = LeadFormValues()
        errors = [:]
        submission = nil
    }

    // MARK: - Helpers

    private func makeSubmission() -> LeadSubmission {
        let rows = formConfig.fields
            .filter { isFieldVisible($0) }
            .map { field in
                LeadSubmission.Row(
                    id: field.name,
                    label: field.label,
                    value: displayValue(for: field)
                )
            }
        return LeadSubmission(rows: rows)
    }

    private func displayValue(for field: FieldConfig) -> String {
        if field.type == .checkbox {
            return formValues.checkboxValue(for: field.name) ? "Yes" : "No"
        }
        let text = formValues.value(for: field.name)
            .trimmingCharacters(in: .whitespacesAndNewlines)
        return text.isEmpty ? "—" : text
    }

    private func config(named name: String) -> FieldConfig? {
        formConfig.fields.first { $0.name == name }
    }

    private func clearErrorsForHiddenFields() {
        for field in formConfig.fields where !isFieldVisible(field) {
            errors[field.name] = nil
        }
    }
}
