import 'package:material_ui/material_ui.dart';
import 'package:toastification/src/built_in/layout/standard/style/neutral_colors.dart';
import 'package:toastification/src/built_in/layout/standard/style/style.dart';
import 'package:toastification/src/utils/color_utils.dart';

class MinimalStandardToastStyle extends BaseStandardToastStyle {
  const MinimalStandardToastStyle({
    required super.type,
    super.providedValues,
    super.flutterTheme,
    super.brightness,
  });

  @override
  DefaultStyleValues get defaults {
    final colors = NeutralColors.of(brightness);

    return DefaultStyleValues(
      primaryColor: type.color.toMaterialColor,
      surfaceLight: colors.surface,
      surfaceDark: colors.onSurface,
      borderSide: BorderSide(color: colors.outline, width: 1.5),
    );
  }

  @override
  Color get iconColor => providedValues?.primaryColor ?? defaults.primaryColor;
}
