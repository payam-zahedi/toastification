import 'package:material_ui/material_ui.dart';

/// The default colors of the built-in styles that don't come from the type.
class NeutralColors {
  const NeutralColors._({
    required this.surface,
    required this.onSurface,
    required this.outline,
  });

  factory NeutralColors.of(Brightness brightness) => switch (brightness) {
    Brightness.light => _light,
    Brightness.dark => _dark,
  };

  static const _light = NeutralColors._(
    surface: Colors.white,
    onSurface: Colors.black,
    outline: Color(0xffEBEBEB),
  );

  static const _dark = NeutralColors._(
    surface: Color(0xff2B2B2B),
    onSurface: Colors.white,
    outline: Color(0xff3F3F3F),
  );

  final Color surface;
  final Color onSurface;
  final Color outline;
}
