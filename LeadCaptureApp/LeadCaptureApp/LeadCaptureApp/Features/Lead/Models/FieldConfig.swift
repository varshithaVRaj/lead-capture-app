//
//  FieldConfig.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import Foundation

struct FieldConfig: Identifiable, Equatable, Sendable {

    let name: String
    let type: FieldType
    let label: String
    let placeholder: String
    let validations: [FieldValidationRule]
    let options: [String]
    let visibilityCondition: FieldVisibilityCondition?

    var id: String {
        name
    }
}

// MARK: - Field Visibility Condition

struct FieldVisibilityCondition: Equatable, Sendable {

    let fieldName: String
    let expectedValue: String
}
