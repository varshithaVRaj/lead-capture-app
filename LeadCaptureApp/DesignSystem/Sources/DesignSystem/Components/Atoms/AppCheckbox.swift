//
//  AppCheckbox.swift
//  DesignSystem
//
//  Created by Varshitha VRaj on 28/11/26.
//



import SwiftUI

public struct AppCheckbox: View {
    private let title: String

    @Binding private var isChecked: Bool

    public init(
        title: String,
        isChecked: Binding<Bool>
    ) {
        self.title = title
        self._isChecked = isChecked
    }

    public var body: some View {
        Button {
            isChecked.toggle()
        } label: {
            HStack(spacing: AppSpacing.medium) {
                Image(
                    systemName: isChecked
                    ? "checkmark.square.fill"
                    : "square"
                )
                .font(.system(size: 22))
                .foregroundStyle(
                    isChecked ? AppColors.primary : AppColors.secondary
                )

                Text(title)
                    .font(AppTypography.body)
                    .foregroundStyle(AppColors.primaryText)

                Spacer()
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
