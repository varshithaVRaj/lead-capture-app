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
        onCheckboxChange: @escaping (Bool) -> Void
    ) -> AnyView {

        let fieldView: AnyView

        switch field.type {

        case .text, .email:
            fieldView = AnyView(
                AppTextField(
                    title: field.label,
                    placeholder: field.placeholder,
                    text: Binding(
                        get: { value },
                        set: { onTextChange($0) }
                    )
                )
            )

        case .select:
            fieldView = AnyView(
                AppSelect(
                    title: field.label,
                    placeholder: field.placeholder,
                    options: field.options,
                    selection: Binding(
                        get: { value },
                        set: { onTextChange($0) }
                    )
                )
            )

        case .textarea:
            fieldView = AnyView(
                AppTextEditor(
                    title: field.label,
                    placeholder: field.placeholder,
                    text: Binding(
                        get: { value },
                        set: { onTextChange($0) }
                    ),
                    characterLimit: 200
                )
            )

        case .checkbox:
            fieldView = AnyView(
                AppCheckbox(
                    title: field.label,
                    isChecked: Binding(
                        get: { isChecked },
                        set: { onCheckboxChange($0) }
                    )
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
}
