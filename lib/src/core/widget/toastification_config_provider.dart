import 'package:material_ui/material_ui.dart';
import 'package:toastification/src/core/toastification_config.dart';

/// the parts of the config a widget can depend on alone, like in [MediaQuery].
enum _ConfigAspect { themeMode }

/// This class is responsible for providing the [ToastificationConfig] to the
/// widget tree
///
/// so you can access it using [ToastificationConfigProvider.of(context)] in the above widgets
///
class ToastificationConfigProvider extends InheritedModel<_ConfigAspect> {
  const ToastificationConfigProvider({
    super.key,
    required this.config,
    required super.child,
  });

  final ToastificationConfig config;

  /// finds the possible nearest [ToastificationConfigProvider] in the upper tree
  static ToastificationConfigProvider? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<ToastificationConfigProvider>();
  }

  /// the brightness of a toast in [context], or null if there is no
  /// [ToastificationConfigProvider] in the upper tree
  ///
  /// [context] is rebuilt when the brightness can change, and not when other
  /// parts of the config change
  static Brightness? maybeBrightnessOf(BuildContext context) {
    final provider = InheritedModel.inheritFrom<ToastificationConfigProvider>(
      context,
      aspect: _ConfigAspect.themeMode,
    );
    return provider?.config.themeMode.resolve(Theme.of(context));
  }

  /// finds the nearest [ToastificationConfigProvider] in the upper tree
  static ToastificationConfigProvider of(BuildContext context) {
    final ToastificationConfigProvider? result = maybeOf(context);
    assert(result != null, 'No ToastificationConfigProvider found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(ToastificationConfigProvider oldWidget) =>
      config != oldWidget.config;

  @override
  bool updateShouldNotifyDependent(
    ToastificationConfigProvider oldWidget,
    Set<Object> dependencies,
  ) => config.themeMode != oldWidget.config.themeMode;
}
