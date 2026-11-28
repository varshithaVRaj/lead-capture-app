//
//  AppSelect.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import SwiftUI
import DesignSystem

public struct AppSelect: View {
    private let title: String
    private let placeholder: String
    private let options: [String]

    @Binding private var selection: String

    public init(
        title: String,
        placeholder: String,
        options: [String],
        selection: Binding<String>
    ) {
        self.title = title
        self.placeholder = placeholder
        self.options = options
        self._selection = selection
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.small) {
            Text(title)
                .font(AppTypography.fieldLabel)
                .foregroundStyle(AppColors.primaryText)

            Menu {
                ForEach(options, id: \.self) { option in
                    Button(option) {
                        selection = option
                    }
                }
            } label: {
                HStack {
                    Text(selection.isEmpty ? placeholder : selection)
                        .foregroundStyle(
                            selection.isEmpty
                            ? AppColors.secondaryText
                            : AppColors.primaryText
                        )

                    Spacer()

                    Image(systemName: "chevron.down")
                        .foregroundStyle(AppColors.secondaryText)
                }
                .font(AppTypography.body)
                .padding(AppSpacing.regular)
                .background(AppColors.surface)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(AppColors.border, lineWidth: 1)
                }
                .contentShape(Rectangle())
            }
        }
    }
}
