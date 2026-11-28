//
//  FormFieldView.swift
//  DesignSystem
//
//  Created by Varshitha VRaj on 28/11/26.
//



import SwiftUI

public struct FormFieldView<Content: View>: View {
    private let label: String
    private let hint: String?
    private let error: String?
    private let content: Content

    public init(
        label: String,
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
            Text(label)
                .font(AppTypography.fieldLabel)
                .foregroundStyle(AppColors.primaryText)

            content

            if let hint {
                Text(hint)
                    .font(AppTypography.caption)
                    .foregroundStyle(AppColors.secondaryText)
            }

            if let error {
                Text(error)
                    .font(AppTypography.error)
                    .foregroundStyle(AppColors.error)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
