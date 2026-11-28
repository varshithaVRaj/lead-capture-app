//
//  LeadFormBuilder.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import Foundation

struct LeadFormBuilder {

    private var fields: [FieldConfig] = []

    // MARK: - Add Field

    mutating func addField(_ field: FieldConfig) {
        fields.append(field)
    }

    // MARK: - Build Form

    func build() -> LeadFormConfig {
        LeadFormConfig(fields: fields)
    }

    // MARK: - Default Lead Form Configuration

    static func makeLeadForm() -> LeadFormConfig {

        var builder = LeadFormBuilder()

        // 1. Full Name
        builder.addField(
            FieldConfig(
                name: "fullName",
                type: .text,
                label: "Full Name",
                placeholder: "Enter your full name",
                validations: [.required],
                options: [],
                visibilityCondition: nil
            )
        )

        // 2. Email
        builder.addField(
            FieldConfig(
                name: "email",
                type: .email,
                label: "Email",
                placeholder: "Enter your email",
                validations: [.required, .validEmail],
                options: [],
                visibilityCondition: nil
            )
        )

        // 3. Lead Type
        builder.addField(
            FieldConfig(
                name: "leadType",
                type: .select,
                label: "Lead Type",
                placeholder: "Select lead type",
                validations: [.required],
                options: ["Individual", "Company"],
                visibilityCondition: nil
            )
        )

        // 4. Company Name
        builder.addField(
            FieldConfig(
                name: "companyName",
                type: .text,
                label: "Company Name",
                placeholder: "Enter company name",
                validations: [.required],
                options: [],
                visibilityCondition: FieldVisibilityCondition(
                    fieldName: "leadType",
                    expectedValue: "Company"
                )
            )
        )

        // 5. Phone
        builder.addField(
            FieldConfig(
                name: "phone",
                type: .text,
                label: "Phone",
                placeholder: "Enter 10-digit phone number",
                validations: [.required, .exactDigitCount(10)],
                options: [],
                visibilityCondition: nil,
                keyboard: .phone,
                hint: "10 digits, numbers only"
            )
        )

        // 6. Notes
        builder.addField(
            FieldConfig(
                name: "notes",
                type: .textarea,
                label: "Notes",
                placeholder: "Enter additional information",
                validations: [.maxLength(200)],
                options: [],
                visibilityCondition: nil,
                span: .full,
                hint: "Optional"
            )
        )

        // 7. Consent
        builder.addField(
            FieldConfig(
                name: "consent",
                type: .checkbox,
                label: "I agree to the terms and conditions",
                placeholder: "",
                validations: [.required],
                options: [],
                visibilityCondition: nil,
                span: .full
            )
        )

        return builder.build()
    }
}
