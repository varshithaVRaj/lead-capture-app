
import SwiftUI
import DesignSystem

struct LeadFormView: View {

    @StateObject private var viewModel = LeadFormViewModel()

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(alignment: .leading, spacing: AppSpacing.large) {

                    // MARK: - Header

                    VStack(alignment: .leading, spacing: AppSpacing.small) {

                        Text("Lead Capture Form")
                            .font(AppTypography.largeTitle)
                            .fontWeight(.bold)

                        Text("Please provide your details below.")
                            .font(AppTypography.body)
                            .foregroundStyle(AppColors.secondaryText)
                    }

                    // MARK: - Dynamic Form

                    DynamicFormView(viewModel: viewModel)

                    // MARK: - Submit Button

                    AppButton(title: "Submit") {
                        _ = viewModel.submitForm()
                    }

                    // MARK: - Success State

                    if viewModel.submission != nil {

                        HStack(spacing: AppSpacing.small) {

                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(AppColors.success)

                            if viewModel.submission != nil {
                                Text("Form submitted successfully!")
                            }
                            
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
            .navigationTitle("Lead Details")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    LeadFormView()
}
