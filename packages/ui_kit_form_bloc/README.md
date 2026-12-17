# ui_kit_form_bloc

`ui_kit` form widgets bound to `stx_flutter_form_bloc` blocs. Import everything through `package:ui_kit_form_bloc/ui_kit_form_bloc.dart`.

Every field draws its label, required mark, helper and error text with `AppFieldOuterDecorator`, and is disabled while its bloc is disabled or read-only.

## Fields

| Widget | Bloc | ui_kit widget |
| --- | --- | --- |
| `TextInputFormField` | `TextFieldBloc` | `AppTextInput` (mask, obscure toggle, focus chaining via `nextFocusNode`) |
| `TextAreaFormField` | `TextFieldBloc` | `AppTextArea` |
| `CheckboxFormField` | `BooleanFieldBloc` | `AppCheckbox`; a `null` value shows unchecked; the required mark follows `title` |
| `SwitchFormField` | `BooleanFieldBloc` | `AppSwitch`; a `null` value shows off; the required mark follows `title` |
| `CheckboxGroupFormField<T>` | `MultiSelectFieldBloc<T>` | a column of `AppCheckbox`, one per option |
| `RadioGroupFormField<T>` | `SelectFieldBloc<T>` | a column of `AppRadio`, one per option |
| `SingleDropdownFormField<T>` | `SelectFieldBloc<T>` | `AppDropdown`; can't be cleared once set unless `isClearable` |
| `MultiDropdownFormField<T>` | `MultiSelectFieldBloc<T>` | `AppDropdown` with `mode: .multiple` |

Options of the group and dropdown fields come from the bloc, and the bloc's disabled options show disabled. Text fields keep their `TextEditingController` in sync with the bloc (`TextFieldBlocMixin`) and call `focusChanged()` on blur, so `ValidationType.onBlur` works; dropdowns call it when their sheet closes.

## Form

- `FormSubmitButton` — full-width primary `AppButton` that submits the form and shows its loading state.
- `CustomFormBlocListener` — a callback per submission status; on failure shows an error toast with the form's error unless `onFailure` is given.

## Errors

`FieldErrorScope` maps the error a field bloc emits (e.g. an encoded validator code) to the text shown under the field. The package knows nothing about the app's localization, so the app provides one scope above its routes (in `MaterialApp.builder`). Without it the raw error string is shown.
