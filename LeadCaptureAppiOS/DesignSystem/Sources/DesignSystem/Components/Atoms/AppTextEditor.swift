//
//  AppTextEditor.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import SwiftUI
import DesignSystem

public struct AppTextEditor: View {
    private let title: String
    private let placeholder: String
    private let characterLimit: Int

    @Binding private var text: String

    public init(
        title: String,
        placeholder: String,
        text: Binding<String>,
        characterLimit: Int = 200
    ) {
        self.title = title
        self.placeholder = placeholder
        self._text = text
        self.characterLimit = characterLimit
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.small) {
            Text(title)
                .font(AppTypography.fieldLabel)
                .foregroundStyle(AppColors.primaryText)

           
            ZStack(alignment: .topLeading) {
                AppColors.surface

                TextEditor(text: $text)
                    .font(AppTypography.body)
                    .padding(AppSpacing.small)
                    .background(Color.clear)
            }
            .frame(minHeight: 120)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .overlay {
                RoundedRectangle(cornerRadius: 8)
                    .stroke(AppColors.border, lineWidth: 1)
            }
            .onChange(of: text) { newValue in
                if newValue.count > characterLimit {
                    text = String(newValue.prefix(characterLimit))
                }
            }


            Text("\(text.count)/\(characterLimit)")
                .font(AppTypography.caption)
                .foregroundStyle(AppColors.secondaryText)
                .frame(maxWidth: .infinity, alignment: .trailing)
        }
    }
}
