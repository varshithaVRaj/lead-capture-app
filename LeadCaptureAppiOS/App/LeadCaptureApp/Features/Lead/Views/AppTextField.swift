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
    private let keyboardType: UIKeyboardType
    private let autocapitalization: TextInputAutocapitalization
    private let isAutocorrectionDisabled: Bool
    private let onFocusChange: ((Bool) -> Void)?

    @Binding private var text: String
    @FocusState private var isFocused: Bool

    public init(
        title: String,
        placeholder: String,
        text: Binding<String>,
        keyboardType: UIKeyboardType = .default,
        autocapitalization: TextInputAutocapitalization = .sentences,
        isAutocorrectionDisabled: Bool = false,
        onFocusChange: ((Bool) -> Void)? = nil
    ) {
        self.title = title
        self.placeholder = placeholder
        self._text = text
        self.keyboardType = keyboardType
        self.autocapitalization = autocapitalization
        self.isAutocorrectionDisabled = isAutocorrectionDisabled
        self.onFocusChange = onFocusChange
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.small) {
            Text(title)
                .font(AppTypography.fieldLabel)
                .foregroundStyle(AppColors.primaryText)

            TextField(placeholder, text: $text)
                .focused($isFocused)
                .keyboardType(keyboardType)
                .textInputAutocapitalization(autocapitalization)
                .autocorrectionDisabled(isAutocorrectionDisabled)
                .font(AppTypography.body)
                .padding(AppSpacing.regular)
                .background(AppColors.surface)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(isFocused ? AppColors.primary : AppColors.border, lineWidth: 1)
                }
                .onChange(of: isFocused) { _, focused in
                    onFocusChange?(focused)
                }
        }
    }
}
