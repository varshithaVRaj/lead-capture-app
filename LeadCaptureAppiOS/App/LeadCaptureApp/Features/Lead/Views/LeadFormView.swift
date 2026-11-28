import SwiftUI
import DesignSystem

struct LeadFormView: View {

    @StateObject private var viewModel = LeadFormViewModel()

    private let summaryID = "submission-summary"

    var body: some View {
        NavigationStack {
            ScrollViewReader { proxy in
                ScrollView {
                    VStack(alignment: .leading, spacing: AppSpacing.large) {

                        VStack(alignment: .leading, spacing: AppSpacing.small) {
                            Text("Lead Capture Form")
                                .font(AppTypography.largeTitle)

                            Text("Please provide your details below.")
                                .font(AppTypography.body)
                                .foregroundStyle(AppColors.secondaryText)
                        }

                        DynamicFormView(
                            viewModel: viewModel,
                            onFieldFocused: { scroll(to: $0, anchor: .center, using: proxy) }
                        )

                        if let submission = viewModel.submission {
                            SubmissionSummaryView(
                                submission: submission,
                                onReset: { viewModel.resetForm() }
                            )
                            .id(summaryID)
                        }
                    }
                    .padding(AppSpacing.formPadding)
                    .frame(maxWidth: 900, alignment: .leading)
                    .frame(maxWidth: .infinity)
                }
                .scrollDismissesKeyboard(.interactively)
                .safeAreaInset(edge: .bottom) { submitBar }
                .onChange(of: viewModel.submission) { _, newValue in
                    if newValue != nil {
                        scroll(to: summaryID, anchor: .top, using: proxy)
                    }
                }
            }
            .navigationTitle("Lead Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                // The phone pad has no Return key, so give it a Done button.
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button("Done") { dismissKeyboard() }
                }
            }
        }
    }

    // MARK: - Pinned submit bar

    private var submitBar: some View {
        AppButton(title: "Submit") {
            dismissKeyboard()
            _ = viewModel.submitForm()
        }
        .padding(.horizontal, AppSpacing.formPadding)
        .padding(.vertical, AppSpacing.medium)
        .frame(maxWidth: 900)
        .frame(maxWidth: .infinity)
        .background(.bar)
    }

    // MARK: - Helpers

    private func scroll(to id: String, anchor: UnitPoint, using proxy: ScrollViewProxy) {
        Task { @MainActor in
            // Let the keyboard / new content settle before scrolling.
            try? await Task.sleep(for: .milliseconds(300))
            withAnimation { proxy.scrollTo(id, anchor: anchor) }
        }
    }

    private func dismissKeyboard() {
        UIApplication.shared.sendAction(
            #selector(UIResponder.resignFirstResponder),
            to: nil, from: nil, for: nil
        )
    }
}

#Preview {
    LeadFormView()
}
