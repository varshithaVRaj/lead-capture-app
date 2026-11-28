//
//  AppTextField.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import SwiftUI
import DesignSystem

public struct AppTextField: View {
    private let title: String
    private let placeholder: String
    @Binding private var text: String

    public init(
        title: String,
        placeholder: String,
        text: Binding<String>
    ) {
        self.title = title
        self.placeholder = placeholder
        self._text = text
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.small) {
            Text(title)
                .font(AppTypography.fieldLabel)
                .foregroundStyle(AppColors.primaryText)

            TextField(placeholder, text: $text)
                .font(AppTypography.body)
                .padding(AppSpacing.regular)
                .background(AppColors.surface)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(AppColors.border, lineWidth: 1)
                }
        }
    }
}
