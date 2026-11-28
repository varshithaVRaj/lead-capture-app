# Lead Capture App

A configuration-driven lead capture form built with **Swift and SwiftUI**. The form creates its fields from a configuration array, validates user input, displays field-level errors, and adapts its layout to compact and regular screen widths.

The project includes a small reusable design system implemented as a **local Swift Package** and uses **MVVM** to separate UI, form state, configuration, and validation logic.

## Requirements

- macOS with a compatible version of Xcode
- An iOS Simulator or iOS device
- Swift and SwiftUI
- No third-party UI or form libraries are used

The app target is currently configured for **iOS 26.5**. The local `DesignSystem` package declares iOS 17 as its minimum supported platform.

## How to install and run

1. Clone or download this repository.
2. Open `LeadCaptureAppiOS/App/LeadCaptureApp.xcodeproj` in Xcode.
3. Allow Xcode to resolve the local `DesignSystem` package.
4. Select the `LeadCaptureApp` scheme.
5. Choose an available iOS Simulator or connected device.
6. Build and run using **Cmd+R**.

No backend service, API credentials, or additional package installation is required.

## Folder structure

```text
lead-capture-app/
├── README.md
└── LeadCaptureAppiOS/
    ├── DesignSystem/                         Local Swift Package
    │   ├── Package.swift
    │   └── Sources/
    │       └── DesignSystem/
    │           ├── Tokens/
    │           │   ├── AppColors.swift
    │           │   ├── AppSpacing.swift
    │           │   ├── AppTypography.swift
    │           │   └── LayoutConstants.swift
    │           └── Components/
    │               ├── Atoms/
    │               │   ├── AppButton.swift
    │               │   ├── AppCheckbox.swift
    │               │   ├── AppSelect.swift
    │               │   ├── AppTextEditor.swift
    │               │   └── AppTextField.swift
    │               └── Molecules/
    │                   └── FormFieldView.swift
    └── App/
        └── LeadCaptureApp.xcodeproj
            └── LeadCaptureApp/
                ├── LeadCaptureAppApp.swift
                ├── ContentView.swift
                └── Features/
                    └── Lead/
                        ├── Configuration/
                        ├── Models/
                        ├── Validation/
                        ├── ViewModel/
                        └── Views/
```

## Design system

The reusable design system is kept separate from the lead feature and is organized into tokens and reusable SwiftUI components.

| Design system element | Location |
|---|---|
| Color tokens | `DesignSystem/Sources/DesignSystem/Tokens/AppColors.swift` |
| Spacing tokens | `DesignSystem/Sources/DesignSystem/Tokens/AppSpacing.swift` |
| Typography tokens | `DesignSystem/Sources/DesignSystem/Tokens/AppTypography.swift` |
| Layout breakpoint | `DesignSystem/Sources/DesignSystem/Tokens/LayoutConstants.swift` |
| Text input, text editor, select, checkbox, button | `DesignSystem/Sources/DesignSystem/Components/Atoms/` |
| Reusable field component (label, control, hint, error) | `DesignSystem/Sources/DesignSystem/Components/Molecules/FormFieldView.swift` |

The `DesignSystem` package does not import or depend on the lead feature. The app depends on the package, keeping the dependency direction one-way.

## Dynamic form configuration

The lead form configuration is defined in:

`LeadCaptureApp/Features/Lead/Configuration/LeadFormBuilder.swift`

The configuration describes each field's name, type, label, placeholder, validation rules, options, and any visibility or layout conditions.

The configured fields are:

- **Full Name** — text, required
- **Email** — email, required, valid email format
- **Lead Type** — select, required; Individual or Company
- **Company Name** — text; displayed and required only when Lead Type is Company
- **Phone** — text, required, exactly 10 digits
- **Notes** — textarea, optional, maximum 200 characters
- **Consent** — checkbox, required

`DynamicFormView` iterates over the configured and currently visible fields. `FormFieldFactory` maps each field type to its corresponding SwiftUI component. This keeps individual field controls out of the main screen and allows the form to be extended through configuration.

## Validation

Validation is separated from the SwiftUI views and is implemented in:

- `Features/Lead/Validation/FormValidating.swift`
- `Features/Lead/Validation/LeadFormValidator.swift`

The validator receives the form configuration and current values, then returns field-level validation errors. Validation rules are declared with the field configuration rather than embedded in reusable UI components.

The form supports the assignment's validation behavior:

- Validate fields when focus leaves them (blur).
- Validate all visible fields on submit.
- Display errors beneath their corresponding fields.
- Prevent submission while validation errors remain.
- Apply the Company Name requirement only while that field is visible.
- Apply the configured email, phone digit-count, and Notes length rules.

The SwiftUI views do not contain lead-specific validation rules.

## MVVM implementation

The lead feature follows MVVM:

- **Model:** `FieldConfig`, `FieldType`, `FieldValidationRule`, `LeadFormValues`, and `LeadSubmission` define the form structure, values, rules, and submitted data.
- **ViewModel:** `LeadFormViewModel` owns the form state and coordinates value updates, validation, submission, and reset actions. It uses the `FormValidating` abstraction so the validator can be supplied as a dependency.
- **View:** `LeadFormView` and `DynamicFormView` display the form and forward user interactions to the ViewModel. `FormFieldFactory` selects the appropriate control for each configured field.

The main data flow is:

```text
User interaction
      ↓
LeadFormView / DynamicFormView
      ↓
LeadFormViewModel updates form values
      ↓
LeadFormValidator evaluates config and values
      ↓
ViewModel publishes updated errors and state
      ↓
SwiftUI updates the displayed form
```

## Local Swift Package integration

The reusable design system is defined in `LeadCaptureAppiOS/DesignSystem/Package.swift`.

The Xcode project references it as a local package using the relative path `../DesignSystem`. The app target links the `DesignSystem` library and imports it with:

```swift
import DesignSystem
```

This keeps reusable design-system components independent of the lead-capture feature.

## Responsive layout and keyboard handling

The responsive layout is implemented in:

`LeadCaptureApp/Features/Lead/Views/Components/LeadFormLayout.swift`

The available width is measured by `DynamicFormView`, and the layout switches based on `LayoutConstants.twoColumnBreakpoint`.

- **Compact width:** fields are arranged in one column and inputs use the available width.
- **Regular width:** fields are arranged in two columns. Full Name and Email appear in the same row. Notes and Consent are configured to span the full row.
- **Keyboard and focus:** the form uses focus handling and scroll-to-field behavior to keep the focused input visible.
- **Submit button:** `LeadFormView` places the submit action in a safe-area inset so it remains accessible while the form scrolls.
- **Safe area:** the screen content and bottom action respect the device's safe area.

## Submission behavior

When the form is valid and submitted, the app displays a summary of the submitted values. The summary is generated from the form configuration and current values. The user can choose **Add another lead** to reset the form.

## Scope

This implementation is limited to the requirements in the assignment. It does not include backend/API integration, authentication, database persistence, third-party UI libraries, or additional form controls.
