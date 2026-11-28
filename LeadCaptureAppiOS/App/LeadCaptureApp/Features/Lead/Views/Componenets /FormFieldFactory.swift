//
//  FormFieldFactory.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import SwiftUI
import DesignSystem

enum FormFieldFactory {

    @MainActor
    static func makeField(
        field: FieldConfig,
        value: String,
        isChecked: Bool,
        error: String?,
        onTextChange: @escaping (String) -> Void,
        onCheckboxChange: @escaping (Bool) -> Void,
        onFocusChange: @escaping (Bool) -> Void
    ) -> AnyView {

        let fieldView: AnyView

        switch field.type {

        case .text, .email:
            let isEmail = field.type == .email
            fieldView = AnyView(
                AppTextField(
                    title: field.label,
                    placeholder: field.placeholder,
                    text: Binding(get: { value }, set: { onTextChange($0) }),
                    keyboardType: keyboardType(for: field),
                    autocapitalization: isEmail ? .never : .sentences,
                    isAutocorrectionDisabled: isEmail,
                    onFocusChange: onFocusChange
                )
            )

        case .select:
            fieldView = AnyView(
                AppSelect(
                    title: field.label,
                    placeholder: field.placeholder,
                    options: field.options,
                    selection: Binding(get: { value }, set: { onTextChange($0) })
                )
            )

        case .textarea:
            fieldView = AnyView(
                AppTextEditor(
                    title: field.label,
                    placeholder: field.placeholder,
                    text: Binding(get: { value }, set: { onTextChange($0) }),
                    characterLimit: maxLength(for: field) ?? 200,
                    onFocusChange: onFocusChange
                )
            )

        case .checkbox:
            fieldView = AnyView(
                AppCheckbox(
                    title: field.label,
                    isChecked: Binding(get: { isChecked }, set: { onCheckboxChange($0) })
                )
            )
        }

        return AnyView(
            VStack(alignment: .leading, spacing: AppSpacing.small) {
                fieldView

                if let error {
                    Text(error)
                        .font(AppTypography.error)
                        .foregroundStyle(AppColors.error)
                }
            }
        )
    }

    // MARK: - Config → UI mapping

    private static func keyboardType(for field: FieldConfig) -> UIKeyboardType {
        if field.type == .email { return .emailAddress }
        switch field.keyboard {
        case .standard: return .default
        case .phone: return .phonePad
        }
    }

    /// Reads the limit from the config instead of hardcoding 200.
    private static func maxLength(for field: FieldConfig) -> Int? {
        for rule in field.validations {
            if case .maxLength(let limit) = rule { return limit }
        }
        return nil
    }
}
