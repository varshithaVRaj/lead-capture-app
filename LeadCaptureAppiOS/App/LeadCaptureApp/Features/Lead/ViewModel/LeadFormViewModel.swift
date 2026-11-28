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

    // MARK: - Form Configuration

    let formConfig: LeadFormConfig

    // MARK: - Form State

    @Published private(set) var formValues = LeadFormValues()

    @Published private(set) var errors: [String: String] = [:]

    @Published private(set) var submission: LeadSubmission?

    @Published private(set) var hasSubmitted = false

    // MARK: - Initializer (Dependency Injection)

    init(
        config: LeadFormConfig = LeadFormBuilder.makeLeadForm(),
        validator: any FormValidating = LeadFormValidator()
    ) {
        self.formConfig = config
        self.validator = validator
    }

    // MARK: - Update Text Values

    func updateText(
        fieldName: String,
        value: String
    ) {
        formValues.updateText(
            fieldName: fieldName,
            value: value
        )

        errors[fieldName] = nil
        submission = nil

        // Clear stale company-name error when hidden
        if fieldName == "leadType", value != "Company" {
            errors["companyName"] = nil
        }
    }

    // MARK: - Update Checkbox Values

    func updateCheckbox(
        fieldName: String,
        value: Bool
    ) {
        formValues.updateCheckbox(
            fieldName: fieldName,
            value: value
        )

        errors[fieldName] = nil
        submission = nil
    }

    // MARK: - Get Field Visibility

    func isFieldVisible(_ field: FieldConfig) -> Bool {

        guard let condition = field.visibilityCondition else {
            return true
        }

        let actualValue = formValues.value(
            for: condition.fieldName
        )

        return actualValue == condition.expectedValue
    }

    // MARK: - Validate Individual Field (On Blur)

    func validateField(fieldName: String) {

        let validationErrors = validator.validate(
            config: formConfig,
            values: formValues
        )

        errors[fieldName] = validationErrors[fieldName]
    }

    // MARK: - Submit Form

    @discardableResult
    func submitForm() -> Bool {

        hasSubmitted = true

        let validationErrors = validator.validate(
            config: formConfig,
            values: formValues
        )

        errors = validationErrors

        guard validationErrors.isEmpty else {
            submission = nil
            return false
        }

        // Preserve the successful submission
        submission = LeadSubmission(values: formValues)

        // Clear inputs for the next lead
        clearFormInputs()

        return true
    }
    
    
    // MARK: - Reset Form Inputs

    private func clearFormInputs() {
        formValues = LeadFormValues()
        errors = [:]
        hasSubmitted = false
    }
    
}
