//
//  FormFieldView.swift
//  DesignSystem
//
//  Created by Varshitha VRaj on 28/11/26.
//



import SwiftUI

/// Label + control + hint + error. The one place these are laid out.
public struct FormFieldView<Content: View>: View {
    private let label: String?
    private let hint: String?
    private let error: String?
    private let content: Content

    public init(
        label: String? = nil,
        hint: String? = nil,
        error: String? = nil,
        @ViewBuilder content: () -> Content
    ) {
        self.label = label
        self.hint = hint
        self.error = error
        self.content = content()
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.small) {
            if let label {
                Text(label)
                    .font(AppTypography.fieldLabel)
                    .foregroundStyle(AppColors.primaryText)
            }

            content

            // An error replaces the hint, so the two never stack.
            if let error {
                Text(error)
                    .font(AppTypography.error)
                    .foregroundStyle(AppColors.error)
                    .fixedSize(horizontal: false, vertical: true)
                    .accessibilityLabel("Error: \(error)")
            } else if let hint {
                Text(hint)
                    .font(AppTypography.caption)
                    .foregroundStyle(AppColors.secondaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
