/// Defines whether built-in toasts use their light or dark colors.
///
/// Set it with [ToastificationConfig.themeMode] on [ToastificationWrapper],
/// or on a [ToastificationConfigProvider] in `MaterialApp.builder`:
/// ```dart
/// ToastificationWrapper(
///   config: ToastificationConfig(
///     themeMode: ToastificationThemeMode.followAppTheme,
///   ),
///   child: MaterialApp(...),
/// );
/// ```
///
/// A `brightness` passed to `show()` wins over it for that toast. Colors you
/// pass to `show()` are applied the same way in both modes.
enum ToastificationThemeMode {
  /// Always use the light colors. This is the default.
  light,

  /// Always use the dark colors.
  dark,

  /// Use the dark colors when `Theme.of(context).brightness` is
  /// [Brightness.dark], so toasts follow the `theme`, `darkTheme` and
  /// `themeMode` of a `package:material_ui` app.
  ///
  /// The theme of a `package:flutter/material.dart` app is a different class
  /// that toasts can't read. Pass `brightness` to `show()` there.
  followAppTheme,
}
