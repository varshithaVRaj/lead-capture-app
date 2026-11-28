//
//  SubmissionSummaryView.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//


import SwiftUI
import DesignSystem

struct SubmissionSummaryView: View {

    let submission: LeadSubmission
    let onReset: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.regular) {

            HStack(spacing: AppSpacing.small) {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(AppColors.success)
                Text("Submitted successfully")
                    .font(AppTypography.title)
            }
            .accessibilityElement(children: .combine)

            VStack(alignment: .leading, spacing: AppSpacing.medium) {
                ForEach(submission.rows) { row in
                    VStack(alignment: .leading, spacing: AppSpacing.xSmall) {
                        Text(row.label)
                            .font(AppTypography.caption)
                            .foregroundStyle(AppColors.secondaryText)

                        Text(row.value)
                            .font(AppTypography.body)
                            .foregroundStyle(AppColors.primaryText)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .accessibilityElement(children: .combine)
                }
            }

            Button("Add another lead", action: onReset)
                .font(AppTypography.subtitle)
                .foregroundStyle(AppColors.primary)
        }
        .padding(AppSpacing.regular)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AppColors.surface)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay {
            RoundedRectangle(cornerRadius: 12)
                .stroke(AppColors.border, lineWidth: 1)
        }
    }
}