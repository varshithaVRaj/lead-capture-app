//
//  FormFieldFactory.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import SwiftUI
import DesignSystem

enum FormFieldFactory {

    /// Maps a field config to its control, wrapped in the shared field component.
    @MainActor
    @ViewBuilder
    static func makeField(
        field: FieldConfig,
        value: String,
        isChecked: Bool,
        error: String?,
        onTextChange: @escaping (String) -> Void,
        onCheckboxChange: @escaping (Bool) -> Void,
        onFocusChange: @escaping (Bool) -> Void
    ) -> some View {
        FormFieldView(
            // The checkbox carries its own text, so it gets no separate label.
            label: field.type == .checkbox ? nil : field.label,
            hint: field.hint,
            error: error
        ) {
            control(
                for: field,
                value: value,
                isChecked: isChecked,
                onTextChange: onTextChange,
                onCheckboxChange: onCheckboxChange,
                onFocusChange: onFocusChange
            )
        }
    }

    // MARK: - Type → control

    @MainActor
    @ViewBuilder
    private static func control(
        for field: FieldConfig,
        value: String,
        isChecked: Bool,
        onTextChange: @escaping (String) -> Void,
        onCheckboxChange: @escaping (Bool) -> Void,
        onFocusChange: @escaping (Bool) -> Void
    ) -> some View {
        switch field.type {

        case .text, .email:
            let isEmail = field.type == .email
            AppTextField(
                placeholder: field.placeholder,
                text: Binding(get: { value }, set: { onTextChange($0) }),
                keyboardType: keyboardType(for: field),
                autocapitalization: isEmail ? .never : .sentences,
                isAutocorrectionDisabled: isEmail,
                onFocusChange: onFocusChange
            )

        case .select:
            AppSelect(
                placeholder: field.placeholder,
                options: field.options,
                selection: Binding(get: { value }, set: { onTextChange($0) })
            )

        case .textarea:
            AppTextEditor(
                text: Binding(get: { value }, set: { onTextChange($0) }),
                characterLimit: maxLength(for: field) ?? 200,
                onFocusChange: onFocusChange
            )

        case .checkbox:
            AppCheckbox(
                title: field.label,
                isChecked: Binding(get: { isChecked }, set: { onCheckboxChange($0) })
            )
        }
    }

    // MARK: - Config → UI mapping

    private static func keyboardType(for field: FieldConfig) -> UIKeyboardType {
        if field.type == .email { return .emailAddress }
        switch field.keyboard {
        case .standard: return .default
        case .phone: return .phonePad
        }
    }

    /// Reads the limit from the config rule instead of hardcoding it.
    private static func maxLength(for field: FieldConfig) -> Int? {
        for rule in field.validations {
            if case .maxLength(let limit) = rule { return limit }
        }
        return nil
    }
}
