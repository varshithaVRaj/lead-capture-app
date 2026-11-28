//
//  DynamicFormView.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import SwiftUI
import DesignSystem

struct DynamicFormView: View {

    @ObservedObject var viewModel: LeadFormViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.large) {

            ForEach(viewModel.formConfig.fields) { field in

                if viewModel.isFieldVisible(field) {

                    FormFieldFactory.makeField(
                        field: field,

                        value: viewModel.formValues.value(
                            for: field.name
                        ),

                        isChecked: viewModel.formValues.checkboxValue(
                            for: field.name
                        ),

                        error: viewModel.errors[field.name],

                        onTextChange: { newValue in
                            viewModel.updateText(
                                fieldName: field.name,
                                value: newValue
                            )
                        },

                        onCheckboxChange: { newValue in
                            viewModel.updateCheckbox(
                                fieldName: field.name,
                                value: newValue
                            )
                        }
                    )
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
