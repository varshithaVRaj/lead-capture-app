//
//  LeadFormLayout.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import SwiftUI
import DesignSystem

struct LeadFormLayout<Content: View>: View {

    let availableWidth: CGFloat
    private let content: Content

    private var isRegularWidth: Bool {
        availableWidth >= LayoutConstants.regularWidth
    }

    init(
        availableWidth: CGFloat,
        @ViewBuilder content: () -> Content
    ) {
        self.availableWidth = availableWidth
        self.content = content()
    }

    var body: some View {
        Group {
            if isRegularWidth {
                LazyVGrid(
                    columns: [
                        GridItem(.flexible(), spacing: AppSpacing.fieldSpacing),
                        GridItem(.flexible(), spacing: AppSpacing.fieldSpacing)
                    ],
                    alignment: .leading,
                    spacing: AppSpacing.fieldSpacing
                ) {
                    content
                }
            } else {
                VStack(spacing: AppSpacing.fieldSpacing) {
                    content
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
