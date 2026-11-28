//
//  LeadFormValidatorTests.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import Testing
@testable import LeadCaptureApp

struct LeadFormValidatorTests {

    private let validator = LeadFormValidator()

    private var config: LeadFormConfig {
        LeadFormBuilder.makeLeadForm()
    }

    // MARK: - Required Field Tests

    @Test func emptyFullNameReturnsError() {
        let values = LeadFormValues()

        let errors = validator.validate(
            config: config,
            values: values
        )

        #expect(errors["fullName"] != nil)
    }

    @Test func emptyEmailReturnsError() {
        let values = LeadFormValues()

        let errors = validator.validate(
            config: config,
            values: values
        )

        #expect(errors["email"] != nil)
    }

    @Test func emptyLeadTypeReturnsError() {
        let values = LeadFormValues()

        let errors = validator.validate(
            config: config,
            values: values
        )

        #expect(errors["leadType"] != nil)
    }

    @Test func emptyPhoneReturnsError() {
        let values = LeadFormValues()

        let errors = validator.validate(
            config: config,
            values: values
        )

        #expect(errors["phone"] != nil)
    }

    @Test func whitespaceOnlyFullNameReturnsError() {
        var values = LeadFormValues()

        values.updateText(
            fieldName: "fullName",
            value: "   "
        )

        let errors = validator.validate(
            config: config,
            values: values
        )

        #expect(errors["fullName"] != nil)
    }

    // MARK: - Email Validation Tests

    @Test func invalidEmailReturnsError() {
        var values = LeadFormValues()

        values.updateText(
            fieldName: "email",
            value: "abc"
        )

        let errors = validator.validate(
            config: config,
            values: values
        )

        #expect(errors["email"] != nil)
    }

    @Test func validEmailDoesNotReturnError() {
        var values = LeadFormValues()

        values.updateText(
            fieldName: "email",
            value: "test@example.com"
        )

        let errors = validator.validate(
            config: config,
            values: values
        )

        #expect(errors["email"] == nil)
    }

    // MARK: - Phone Validation Tests

    @Test func nineDigitPhoneReturnsError() {
        var values = LeadFormValues()

        values.updateText(
            fieldName: "phone",
            value: "123456789"
        )

        let errors = validator.validate(
            config: config,
            values: values
        )

        #expect(errors["phone"] != nil)
    }

    @Test func tenDigitPhoneDoesNotReturnError() {
        var values = LeadFormValues()

        values.updateText(
            fieldName: "phone",
            value: "9876543210"
        )

        let errors = validator.validate(
            config: config,
            values: values
        )

        #expect(errors["phone"] == nil)
    }

    @Test func elevenDigitPhoneReturnsError() {
        var values = LeadFormValues()

        values.updateText(
            fieldName: "phone",
            value: "12345678901"
        )

        let errors = validator.validate(
            config: config,
            values: values
        )

        #expect(errors["phone"] != nil)
    }

    @Test func phoneContainingLettersReturnsError() {
        var values = LeadFormValues()

        values.updateText(
            fieldName: "phone",
            value: "12345abcde"
        )

        let errors = validator.validate(
            config: config,
            values: values
        )

        #expect(errors["phone"] != nil)
    }

    // MARK: - Conditional Company Name Tests

    @Test func companyNameIsRequiredForCompanyLead() {
        var values = LeadFormValues()

        values.updateText(
            fieldName: "leadType",
            value: "Company"
        )

        let errors = validator.validate(
            config: config,
            values: values
        )

        #expect(errors["companyName"] != nil)
    }

    @Test func companyNameIsNotRequiredForIndividualLead() {
        var values = LeadFormValues()

        values.updateText(
            fieldName: "leadType",
            value: "Individual"
        )

        let errors = validator.validate(
            config: config,
            values: values
        )

        #expect(errors["companyName"] == nil)
    }

    @Test func companyNameWithValueIsValidForCompanyLead() {
        var values = LeadFormValues()

        values.updateText(
            fieldName: "leadType",
            value: "Company"
        )

        values.updateText(
            fieldName: "companyName",
            value: "Acme Technologies"
        )

        let errors = validator.validate(
            config: config,
            values: values
        )

        #expect(errors["companyName"] == nil)
    }

    // MARK: - Notes Validation Tests

    @Test func emptyNotesDoesNotReturnError() {
        let values = LeadFormValues()

        let errors = validator.validate(
            config: config,
            values: values
        )

        #expect(errors["notes"] == nil)
    }

    @Test func notesWith200CharactersAreValid() {
        var values = LeadFormValues()

        values.updateText(
            fieldName: "notes",
            value: String(repeating: "a", count: 200)
        )

        let errors = validator.validate(
            config: config,
            values: values
        )

        #expect(errors["notes"] == nil)
    }

    @Test func notesExceeding200CharactersReturnError() {
        var values = LeadFormValues()

        values.updateText(
            fieldName: "notes",
            value: String(repeating: "a", count: 201)
        )

        let errors = validator.validate(
            config: config,
            values: values
        )

        #expect(errors["notes"] != nil)
    }

    // MARK: - Consent Validation Tests

    @Test func uncheckedConsentReturnsError() {
        var values = LeadFormValues()

        values.updateCheckbox(
            fieldName: "consent",
            value: false
        )

        let errors = validator.validate(
            config: config,
            values: values
        )

        #expect(errors["consent"] != nil)
    }

    @Test func checkedConsentDoesNotReturnError() {
        var values = LeadFormValues()

        values.updateCheckbox(
            fieldName: "consent",
            value: true
        )

        let errors = validator.validate(
            config: config,
            values: values
        )

        #expect(errors["consent"] == nil)
    }
}
