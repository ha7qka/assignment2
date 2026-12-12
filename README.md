# Assignment 2 – Styling, Input and Forms

Builds on the A1 screens (Profile + Catalog) and adds a Registration screen.

## How to run

```bash
flutter create .   # only needed once, generates the platform folders
flutter pub get
flutter run
```

## Project structure

```
lib/main.dart                        MaterialApp with light/dark themes
lib/theme.dart                       Themes (ColorScheme.fromSeed), custom font, button styles, theme toggle
lib/screens/home_screen.dart         Bottom tabs: Profile / Catalog / Register
lib/screens/profile_screen.dart      A1 screen 1, restyled with theme values
lib/screens/catalog_screen.dart      A1 screen 2, restyled with theme values
lib/screens/registration_screen.dart Registration form
lib/models/catalog_item.dart         Catalog data (from A1)
test/screenshots_test.dart           Renders the screenshots below and tests the form
```

## Part 1 – Theming

| Requirement | Where |
|---|---|
| Light + dark theme with `ColorScheme.fromSeed`, `themeMode` follows system | `theme.dart`, `main.dart` (`ThemeMode.system` by default) |
| Theme toggle | `ThemeToggleButton` in every AppBar (updates a `ValueNotifier<ThemeMode>`) |
| One custom font in `pubspec.yaml`, applied through the theme | Poppins, set once with `fontFamily` in `ThemeData` |
| Only theme values in screens | All screens use `colorScheme` and `textTheme`; no `Colors.xxx` outside `theme.dart` |

## Part 2 – Registration form

| Requirement | Where |
|---|---|
| `Form` + `GlobalKey<FormState>` | `_formKey` |
| Full name (required, ≥ 3 chars) | `TextFormField` + validator |
| Email (email keyboard, regex) | `TextInputType.emailAddress` + `RegExp` |
| Password (obscured, ≥ 8 chars, show/hide) | `obscureText` + suffix `IconButton` |
| Phone (digits only) | `FilteringTextInputFormatter.digitsOnly` + 10-digit limit |
| Major (required) | `DropdownButtonFormField` |
| Terms checkbox (must be ticked) | `FormField<bool>` wrapping `CheckboxListTile` |
| Experience level | `Slider` with `divisions: 4` and `label` |
| Validate on Submit | `_formKey.currentState!.validate()` |
| On success | `save()`, then a `SnackBar` (`ScaffoldMessenger`) and an `AlertDialog` summary |
| Reset | `reset()` + clears controllers and state |
| Re-validate while typing after first failed submit | `autovalidateMode` switches to `onUserInteraction` |
| Gesture | `Dismissible` swipe-to-delete list of submitted registrations + `GestureDetector` long press clears the name field |
| Modern buttons | `FilledButton`, `OutlinedButton`, `TextButton`, styled with `styleFrom` in the theme |

## Screenshots

Rendered by `test/screenshots_test.dart`.

| Light theme | Dark theme | Dark catalog |
|---|---|---|
| ![](screenshots/light.png) | ![](screenshots/dark.png) | ![](screenshots/dark_catalog.png) |

| Validation errors | Successful submit |
|---|---|
| ![](screenshots/validation.png) | ![](screenshots/success_dialog.png) |
