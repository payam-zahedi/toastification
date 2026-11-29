import 'package:material_ui/material_ui.dart';

/// Defines whether built-in toasts use their light or dark colors.
///
/// ```dart
/// ToastificationWrapper(
///   config: ToastificationConfig(
///     themeMode: ToastificationThemeMode.followAppTheme,
///   ),
///   child: MaterialApp(...),
/// );
/// ```
enum ToastificationThemeMode {
  /// Always use the light colors. This is the default.
  light,

  /// Always use the dark colors.
  dark,

  /// Follow the app's theme, which must come from `package:material_ui`.
  followAppTheme;

  /// The brightness of a toast in an app with [theme].
  Brightness resolve(ThemeData theme) => switch (this) {
    light => Brightness.light,
    dark => Brightness.dark,
    followAppTheme => theme.brightness,
  };
}
