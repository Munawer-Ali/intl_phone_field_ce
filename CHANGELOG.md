## [4.0.4]

* Screenshot on pub.dev and in the README, topics for pub.dev search.

## [4.0.3]

* Imports `package:flutter/widgets.dart` wherever Material isn't needed, so the package analyzes cleanly on Flutter 3.47+ (Material moving to `material_ui`) and still supports older Flutter versions.

## [4.0.2]

- Secure links in README, lint fixes.

## [4.0.1]

- README: FAQ.

## [4.0.0]

First release as `intl_phone_field_ce`, a maintained fork of `intl_phone_field` 3.3.0.

**Breaking**
- Requires Dart 3.4 / Flutter 3.22.
- Non numeric input now fails validation with `invalidNumberMessage`.
- `validator` is called from the form validator, so its message shows on `FormState.validate()` and alongside the length check.

**Fixes**
- Italy listed as Italy (+39), Cayman Islands +1345, Vatican City +39 06698 (#454 by @Brughth)
- Phone lengths: Argentina, Uruguay (#449), Indonesia (#385), Belarus (#375), Brazil (#335), Madagascar (#326), Kenya (#432), Congo (#404)
- Guernsey, Jersey and Isle of Man get their region codes, +44 numbers resolve to the United Kingdom
- Country button shows the region code, e.g. `+44 1481`
- Changing the country calls `onChanged` with the new number (#416)
- RangeError when tapping a country in the picker (#454)
- Initial value with country code is only stripped when it is longer than maxLength
- `PhoneNumber.fromCompleteNumber` accepts spaces and dashes (#364 by @ibraheemalayan)
- Locale lookup uses lowercase language codes (#403, #332)
- Updated Syria flag (#448)

**New**
- `flagSize` (#447), `onTapOutside` (#441), `scrollPadding` (#355 by @mattbajorek)
- `PickerDialogStyle.searchFieldTextStyle` (#336, #414)
- Custom `autofillHints` (#368 by @benlrichards)

## [3.3.0] - Release

- Add `magnifierConfiguration` to customize the magnifier.
- Add `formFieldKey` for the phone input text field key.
- Update phone number length of several countries.

## [3.2.0] - Release

- Add `autofillHints` and disable posibility.
- Improve search (#243).
- Sort countries by name ascending (#243).
- Use flag emoji instead of images on mobile (#243).
- Add country name translations (#243).
- Fix `initialCountryCode` and add dial code support (58152d7cbefaf410c710d2e64680a9e4dd6015dd and 43362292198abc03ea1ce642ed5baa33b9fd8445).
- Add [flutter_lints](https://pub.dev/packages/flutter_lints) (6c19cbec745502e3865b9190cd1d399f7e909ddb).
- Update phone number length of several countries.

## [3.1.0] - Release

- **Breaking** `validator` function parameter type is [PhoneNumber] now instead of [String].
- Add `width` property to [PickerDialogStyle]
- Add `flagsButtonMargin` property
- Update phone number length of several countries.

## [3.0.1] - Release

- Fix [#146](https://github.com/vanshg395/intl_phone_field/issues/146)

## [3.0.0] - Release

- Add minimal country length.
- Update minimum and maximum length of phone numbers of several countries.
- Support country search by dial code.
- Move flag button to TextFormField's `prefixIcon` (always displayed and get rid of alignment issues).
- Add `dropdownTextStyle`, customize style use for the country dial code.
- Add `disableLengthCheck`, disable view minimum and maximum length check.
- Add a CountryPickerDialog widget and PickerDialogStyle (set of styles to allow the country search dialog customization).
- Add `flagsButtonPadding`, set custom padding around flag button.
- Add `invalidNumberMessage`, te message to be displayed on validation error.
- Add cursor customization options: `cursorColor`, `cursorHeight`, `cursorRadius`, `cursorWidth` and `showCursor`.
- Switch from country List of Maps to List of Country objects.
- `keyboardAppearance` use default `ThemeData.brightness`
- **Breaking** Rename `dropDownIcon` to `dropdownIcon` and `iconPosition` to `dropdownIconPosition`.
- **Breaking** Remove `autovalidate`.
- **Breaking** Add asynchronous validation.

## [2.1.0] - Added more parameters

- **Breaking** dropDownArrowIcon and dropDownArrowColor parameters are now replaced by dropDownIcon.
- Control autovalidateMode of text input added.
- showCountryFlag param added.
- textAlignVertical param added.
- Icon position feature added.
- Setting enabled to false disable the dropdown button too.
- Update maximum length of phone numbers of several countries.
- Minor fixes.

## [2.0.1] - Release

- Update maximum length of phone numbers of several countries.
- Add dropDownArrowIcon parameter.

## [2.0.0] - Null-Safe Compatibility.

- Package is now null-safe.
- onCountryChanged param added.
- Other Fixes.

## [1.4.2] - Improved Documentation.

- Color change for Dropdown Icon and Dialog is now added.

## [1.4.1] - Improved Documentation.

- More Documentation added for properties.

## [1.4.0] - Bug Fixes and improvements.

- Searchbar label text can be now set.
- Picker popup bug fixed.

## [1.3.0] - Added more parameters

- Initial Value can now be set.
- Phone field now returns ISO County code as well in onSaved, onChanged.
- Minor fixes.

## [1.2.0] - Added more common parameters

- Added some more necessary parameters available for a normal textfield.
- Minor fixes.

## [1.1.0] - Added Styling Elements

- Added styling of the country selection button.
- Added support for input formatters.
- Minor fixes.

## [1.0.1] - Release

- A Basic validator added.
- Updated README.

## [1.0.0] - Release

- A Custom Phone Input TextFormField.
