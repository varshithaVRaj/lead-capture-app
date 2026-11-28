//
//  LeadFormViewModelTests.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import Testing
@testable import LeadCaptureApp

@MainActor
struct LeadFormViewModelTests {

    // MARK: - Test Helpers

    private func makeViewModel() -> LeadFormViewModel {
        LeadFormViewModel()
    }

    private func makeValidViewModel() -> LeadFormViewModel {
        let viewModel = makeViewModel()

        viewModel.updateText(
            fieldName: "fullName",
            value: "Varshitha"
        )

        viewModel.updateText(
            fieldName: "email",
            value: "varshitha@example.com"
        )

        viewModel.updateText(
            fieldName: "leadType",
            value: "Individual"
        )

        viewModel.updateText(
            fieldName: "phone",
            value: "9876543210"
        )

        viewModel.updateCheckbox(
            fieldName: "consent",
            value: true
        )

        return viewModel
    }

    // MARK: - Updating Field Values

    @Test func updateTextUpdatesFormValue() {
        let viewModel = makeViewModel()

        viewModel.updateText(
            fieldName: "fullName",
            value: "Varshitha"
        )

        #expect(
            viewModel.formValues.value(for: "fullName")
                == "Varshitha"
        )
    }

    @Test func updateCheckboxUpdatesFormValue() {
        let viewModel = makeViewModel()

        viewModel.updateCheckbox(
            fieldName: "consent",
            value: true
        )

        #expect(
            viewModel.formValues.checkboxValue(for: "consent")
        )
    }

    // MARK: - Blur Validation

    @Test func validateFieldOnBlurUpdatesErrors() {
        let viewModel = makeViewModel()

        viewModel.updateText(
            fieldName: "email",
            value: "invalid-email"
        )

        // Simulate the field losing focus.
        viewModel.validateField(fieldName: "email")

        #expect(viewModel.errors["email"] != nil)
    }

    @Test func validateFieldRemovesErrorForValidValue() {
        let viewModel = makeViewModel()

        viewModel.updateText(
            fieldName: "email",
            value: "invalid-email"
        )

        viewModel.validateField(fieldName: "email")

        #expect(viewModel.errors["email"] != nil)

        viewModel.updateText(
            fieldName: "email",
            value: "test@example.com"
        )

        viewModel.validateField(fieldName: "email")

        #expect(viewModel.errors["email"] == nil)
    }

    // MARK: - Error Management

    @Test func updatingFieldClearsItsPreviousError() {
        let viewModel = makeViewModel()

        viewModel.updateText(
            fieldName: "email",
            value: "invalid"
        )

        viewModel.validateField(fieldName: "email")

        #expect(viewModel.errors["email"] != nil)

        viewModel.updateText(
            fieldName: "email",
            value: "test@example.com"
        )

        #expect(viewModel.errors["email"] == nil)
    }

    // MARK: - Submission Tests

    @Test func invalidFormBlocksSubmission() {
        let viewModel = makeViewModel()

        let result = viewModel.submitForm()

        #expect(result == false)
        #expect(viewModel.submission == nil)
        #expect(!viewModel.errors.isEmpty)
    }

    @Test func invalidSubmissionDisplaysAllCurrentErrors() {
        let viewModel = makeViewModel()

        _ = viewModel.submitForm()

        #expect(viewModel.errors["fullName"] != nil)
        #expect(viewModel.errors["email"] != nil)
        #expect(viewModel.errors["leadType"] != nil)
        #expect(viewModel.errors["phone"] != nil)
        #expect(viewModel.errors["consent"] != nil)
    }

    @Test func validFormAllowsSubmission() {
        let viewModel = makeValidViewModel()

        let result = viewModel.submitForm()

        #expect(result == true)
        #expect(viewModel.errors.isEmpty)
        #expect(viewModel.submission != nil)
    }

    @Test func successfulSubmissionContainsEnteredValues() {
        let viewModel = makeValidViewModel()

        let result = viewModel.submitForm()

        #expect(result == true)

        let nameRow = viewModel.submission?.rows.first {
            $0.id == "fullName"
        }

        let emailRow = viewModel.submission?.rows.first {
            $0.id == "email"
        }

        #expect(nameRow?.value == "Varshitha")
        #expect(emailRow?.value == "varshitha@example.com")
    }

    @Test func submissionDoesNotContainHiddenCompanyName() {
        let viewModel = makeValidViewModel()

        _ = viewModel.submitForm()

        let companyRow = viewModel.submission?.rows.first {
            $0.id == "companyName"
        }

        #expect(companyRow == nil)
    }

    // MARK: - Conditional Field Visibility

    @Test func companyNameBecomesVisibleForCompanyLead() {
        let viewModel = makeViewModel()

        viewModel.updateText(
            fieldName: "leadType",
            value: "Company"
        )

        let companyField = viewModel.formConfig.fields.first {
            $0.name == "companyName"
        }

        #expect(companyField != nil)

        if let companyField {
            #expect(viewModel.isFieldVisible(companyField))
        }
    }

    @Test func companyNameBecomesHiddenForIndividualLead() {
        let viewModel = makeViewModel()

        viewModel.updateText(
            fieldName: "leadType",
            value: "Individual"
        )

        let companyField = viewModel.formConfig.fields.first {
            $0.name == "companyName"
        }

        #expect(companyField != nil)

        if let companyField {
            #expect(!viewModel.isFieldVisible(companyField))
        }
    }

    @Test func hiddenCompanyNameErrorIsCleared() {
        let viewModel = makeViewModel()

        // Select Company.
        viewModel.updateText(
            fieldName: "leadType",
            value: "Company"
        )

        // Validate empty Company Name.
        viewModel.validateField(fieldName: "companyName")

        #expect(viewModel.errors["companyName"] != nil)

        // Switch to Individual.
        viewModel.updateText(
            fieldName: "leadType",
            value: "Individual"
        )

        // The hidden field's error should be removed.
        #expect(viewModel.errors["companyName"] == nil)
    }

    // MARK: - Reset Form

    @Test func resetFormClearsAllValues() {
        let viewModel = makeValidViewModel()

        viewModel.resetForm()

        #expect(
            viewModel.formValues.value(for: "fullName").isEmpty
        )

        #expect(
            viewModel.formValues.value(for: "email").isEmpty
        )

        #expect(
            viewModel.formValues.value(for: "phone").isEmpty
        )

        #expect(
            !viewModel.formValues.checkboxValue(for: "consent")
        )
    }

    @Test func resetFormClearsErrors() {
        let viewModel = makeViewModel()

        _ = viewModel.submitForm()

        #expect(!viewModel.errors.isEmpty)

        viewModel.resetForm()

        #expect(viewModel.errors.isEmpty)
    }

    @Test func resetFormClearsSubmission() {
        let viewModel = makeValidViewModel()

        _ = viewModel.submitForm()

        #expect(viewModel.submission != nil)

        viewModel.resetForm()

        #expect(viewModel.submission == nil)
    }
}
