# Lead Capture App

A lead capture form for iOS, built with Swift and SwiftUI. The form renders itself from a config array, validates on blur and on submit, and adapts from a narrow iPhone (one column) to iPad (two columns).

The UI is built on a small design system, organised as a **local Swift Package**. It uses **MVVM**, and it has **no third-party libraries**.

## Requirements

- Xcode 26 or later
- iOS 26.5 Simulator or device (the design system package itself supports iOS 17+)
- Tested on: iPhone SE, iPhone 17 Pro, iPad (edit this list to match what you tested)

## How to install and run

1. Clone the repository.
2. Open `LeadCaptureAppiOS/App/LeadCaptureApp.xcodeproj` in Xcode.
3. Wait for Xcode to resolve the local `DesignSystem` package (shown under **Package Dependencies**).
4. Choose the **LeadCaptureApp** scheme and an iOS Simulator, for example iPhone SE or iPad.
5. Press **Cmd+R**.

There is nothing else to install and no backend to run.

## Folder layout

```
lead-capture-app/
├── README.md
└── LeadCaptureAppiOS/
    ├── DesignSystem/                      Local Swift Package (reusable, no lead code)
    │   ├── Package.swift
    │   └── Sources/DesignSystem/
    │       ├── Tokens/                    Colors, spacing, typography, layout breakpoint
    │       └── Components/
    │           ├── Atoms/                 Text field, text editor, select, checkbox, button
    │           └── Molecules/             FormFieldView (label, control, hint, error)
    └── App/
        ├── LeadCaptureApp.xcodeproj
        └── LeadCaptureApp/
            ├── LeadCaptureAppApp.swift    App entry point
            ├── ContentView.swift
            └── Features/Lead/             Everything specific to the lead form
                ├── Configuration/         The form config
                ├── Models/                FieldConfig, FieldType, rules, values, submission
                ├── Validation/            Validation rules
                ├── ViewModel/             LeadFormViewModel
                └── Views/                 Screen, form, layout, field factory
```

## Where things live

| What | Where |
|---|---|
| Tokens (color, spacing, typography) | `DesignSystem/Sources/DesignSystem/Tokens/` (`AppColors`, `AppSpacing`, `AppTypography`) |
| Two-column breakpoint token | `Tokens/LayoutConstants.swift` (`twoColumnBreakpoint`) |
| Atoms (reusable components) | `DesignSystem/Sources/DesignSystem/Components/Atoms/` |
| Field component (label, control, hint, error) | `Components/Molecules/FormFieldView.swift` |
| Form config | `Features/Lead/Configuration/LeadFormBuilder.swift` |
| Field model (name, type, label, validations, span, hint…) | `Features/Lead/Models/FieldConfig.swift` |
| Validation rules | `Features/Lead/Validation/LeadFormValidator.swift` |
| Type → SwiftUI view mapping | `Features/Lead/Views/Components/FormFieldFactory.swift` |

The design system does not import or know about anything in `Features/Lead`.

## How to add a field

Adding a field means adding one config entry in `LeadFormBuilder.makeLeadForm()`. The screen, the layout and the submitted-values card do not change.

```swift
builder.addField(
    FieldConfig(
        name: "city",
        type: .text,
        label: "City",
        placeholder: "Enter your city",
        validations: [.required],
        options: [],
        visibilityCondition: nil
    )
)
```

Optional properties on `FieldConfig`:

- `span: .full` makes the field take the whole row in the two-column layout.
- `keyboard: .phone` selects the number pad.
- `hint: "…"` shows helper text under the control.
- `visibilityCondition` shows the field only when another field has a given value (Company name uses this with Lead type).

Supported types: `text`, `email`, `select`, `textarea`, `checkbox`.

## Validation

Validation lives in one place: `LeadFormValidator`, which conforms to the `FormValidating` protocol.

- It is a pure function: `validate(config:values:) -> [fieldName: errorMessage]`. It has no UI state and no side effects.
- Rules are declared in the config (`.required`, `.validEmail`, `.exactDigitCount(10)`, `.maxLength(200)`). The first failing rule for a field produces its message.
- Fields hidden by their visibility condition are skipped, so Company name is required only while Lead type is Company.
- **On blur:** when a field loses focus, the ViewModel validates it and the error appears under that field. Select and checkbox validate as soon as a value is chosen, since they have no keyboard focus.
- **On submit:** every visible field is validated and every error is shown. Submit is blocked while any error exists.
- The SwiftUI views contain no lead-specific rules.

## How MVVM is implemented

- **Model:** `FieldConfig`, `FieldType`, `FieldValidationRule`, `LeadFormValues` and `LeadSubmission`, which are plain value types with no UI code.
- **ViewModel:** `LeadFormViewModel` is a `@MainActor` `ObservableObject`. It owns the state (`formValues`, `errors`, `submission`) as `@Published private(set)` properties. It exposes intents: `updateText`, `updateCheckbox`, `validateField`, `submitForm` and `resetForm`. The validator is injected through `FormValidating`.
- **View:** `LeadFormView` creates the ViewModel with `@StateObject`. `DynamicFormView` observes it and renders one field per visible config entry. Views only read state and call ViewModel methods.

Data flow: user input → ViewModel updates `formValues` → validator returns errors → ViewModel publishes → views re-render.

## How the local Swift Package is integrated

- `LeadCaptureAppiOS/DesignSystem/Package.swift` declares a `DesignSystem` library product (iOS 17+).
- The app project references it as a **local package** with the relative path `../DesignSystem`. It appears under Package Dependencies in Xcode, and the `DesignSystem` library is linked to the app target.
- App code uses it with `import DesignSystem`. Components and tokens are `public`.
- Dependencies point one way: the app depends on the package, and the package never depends on the app.

## Responsive layouts

| Layout | Files that own it |
|---|---|
| Compact (one column, full-width inputs) | `Features/Lead/Views/Components/LeadFormLayout.swift` (single-column branch) |
| Regular (two columns) | `Features/Lead/Views/Components/LeadFormLayout.swift` (two-column branch) |
| Width measurement | `Features/Lead/Views/DynamicFormView.swift` |
| Safe area, keyboard handling, pinned Submit | `Features/Lead/Views/LeadFormView.swift` |
| Breakpoint value | `DesignSystem/.../Tokens/LayoutConstants.swift` |

How it works:

- `DynamicFormView` measures the available width. At or above `LayoutConstants.twoColumnBreakpoint` (600 pt), `LeadFormLayout` arranges fields in two columns. Below it, it uses one column.
- Fields marked `span: .full` (Notes, Consent) take the whole row. Other fields pair up, so Full name and Email share a row.
- **Keyboard:** each text atom reports focus changes. When a field gains focus, `ScrollViewReader` scrolls it into view. The scroll view also dismisses the keyboard interactively, and the phone pad has a Done button.
- **Submit button:** it is pinned with `safeAreaInset(edge: .bottom)`, so it stays reachable and sits above the keyboard.
- **Safe area:** content sits inside the safe area by default, and the pinned bar respects it.

## Submitted values

After a successful submit, a summary card shows every visible field and its value. It is built from the config, so new fields appear in it automatically. Editing a field hides the card, and **Add another lead** clears the form.

## Tests

Unit tests for `LeadFormValidator` cover required fields, email format, the 10-digit phone rule, the notes length limit, and Company name being required only when visible. Run them with **Cmd+U**.

## Out of scope

No backend or API, no authentication, no persistence, no third-party UI or form libraries, and no form controls beyond those in the brief.
