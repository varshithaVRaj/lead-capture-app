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
    var onFieldFocused: (String) -> Void = { _ in }

    @State private var availableWidth: CGFloat = 0

    private var visibleFields: [FieldConfig] {
        viewModel.formConfig.fields.filter { viewModel.isFieldVisible($0) }
    }

    var body: some View {
        LeadFormLayout(fields: visibleFields, availableWidth: availableWidth) { field in
            FormFieldFactory.makeField(
                field: field,
                value: viewModel.formValues.value(for: field.name),
                isChecked: viewModel.formValues.checkboxValue(for: field.name),
                error: viewModel.errors[field.name],
                onTextChange: { viewModel.updateText(fieldName: field.name, value: $0) },
                onCheckboxChange: { viewModel.updateCheckbox(fieldName: field.name, value: $0) },
                onFocusChange: { focused in
                    if focused {
                        onFieldFocused(field.name)
                    } else {
                        viewModel.validateField(fieldName: field.name)
                    }
                }
            )
            .id(field.name)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .onGeometryChange(for: CGFloat.self) { $0.size.width } action: { availableWidth = $0 }
    }
}
