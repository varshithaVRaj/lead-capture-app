import SwiftUI
import DesignSystem

struct LeadFormView: View {

    @StateObject private var viewModel = LeadFormViewModel()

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
                            onFieldFocused: { scroll(to: $0, using: proxy) }
                        )

                        if viewModel.submission != nil {
                            HStack(spacing: AppSpacing.small) {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(AppColors.success)
                                Text("Form submitted successfully!")
                            }
                            .padding(AppSpacing.regular)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(AppColors.surface)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                    }
                    .padding(AppSpacing.formPadding)
                    .frame(maxWidth: 900, alignment: .leading)
                    .frame(maxWidth: .infinity)
                }
                .scrollDismissesKeyboard(.interactively)
                .safeAreaInset(edge: .bottom) { submitBar }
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

    private func scroll(to id: String, using proxy: ScrollViewProxy) {
        Task { @MainActor in
            // Wait for the keyboard to appear so the visible area is correct.
            try? await Task.sleep(for: .milliseconds(300))
            withAnimation { proxy.scrollTo(id, anchor: .center) }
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
