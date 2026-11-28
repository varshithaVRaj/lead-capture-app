//
//  AppTextEditor.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import SwiftUI

public struct AppTextEditor: View {
    private let characterLimit: Int
    private let onFocusChange: ((Bool) -> Void)?

    @Binding private var text: String
    @FocusState private var isFocused: Bool

    public init(
        text: Binding<String>,
        characterLimit: Int = 200,
        onFocusChange: ((Bool) -> Void)? = nil
    ) {
        self._text = text
        self.characterLimit = characterLimit
        self.onFocusChange = onFocusChange
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.xSmall) {
            TextEditor(text: $text)
                .focused($isFocused)
                .font(AppTypography.body)
                .frame(minHeight: 120)
                .padding(AppSpacing.small)
                .scrollContentBackground(.hidden)
                .background(AppColors.surface)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(isFocused ? AppColors.primary : AppColors.border, lineWidth: 1)
                }
                .onChange(of: text) { _, newValue in
                    if newValue.count > characterLimit {
                        text = String(newValue.prefix(characterLimit))
                    }
                }
                .onChange(of: isFocused) { _, focused in
                    onFocusChange?(focused)
                }

            Text("\(text.count)/\(characterLimit)")
                .font(AppTypography.caption)
                .foregroundStyle(AppColors.secondaryText)
                .frame(maxWidth: .infinity, alignment: .trailing)
        }
    }
}
