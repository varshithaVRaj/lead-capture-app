//
//  AppButton.swift
//  DesignSystem
//
//  Created by Varshitha VRaj on 28/11/26.
//



import SwiftUI

public struct AppButton: View {
    private let title: String
    private let isLoading: Bool
    private let action: () -> Void

    public init(
        title: String,
        isLoading: Bool = false,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.isLoading = isLoading
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: AppSpacing.small) {
                if isLoading {
                    ProgressView()
                        .tint(.white)
                }

                Text(title)
                    .font(AppTypography.subtitle)
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(AppSpacing.regular)
            .background(AppColors.primary)
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .disabled(isLoading)
    }
}
