import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

void main() {
  group('StandardToastStyleFactory', () {
    test('creates MinimalStandardToastStyle', () {
      final style = StandardToastStyleFactory.createStyle(
        style: StandardStyle.minimal,
        type: ToastificationType.info,
      );

      expect(style, isA<MinimalStandardToastStyle>());
    });

    test('creates FilledStandardToastStyle', () {
      final style = StandardToastStyleFactory.createStyle(
        style: StandardStyle.fillColored,
        type: ToastificationType.success,
      );

      expect(style, isA<FilledStandardToastStyle>());
    });

    test('creates FlatStandardColoredToastStyle', () {
      final style = StandardToastStyleFactory.createStyle(
        style: StandardStyle.flatColored,
        type: ToastificationType.warning,
      );

      expect(style, isA<FlatStandardColoredToastStyle>());
    });

    test('creates FlatStandardToastStyle', () {
      final style = StandardToastStyleFactory.createStyle(
        style: StandardStyle.flat,
        type: ToastificationType.error,
      );

      expect(style, isA<FlatStandardToastStyle>());
    });

    test('creates SimpleStandardToastStyle', () {
      final style = StandardToastStyleFactory.createStyle(
        style: StandardStyle.simple,
        type: ToastificationType.info,
      );

      expect(style, isA<SimpleStandardToastStyle>());
    });
  });

  for (final (brightness, surface, onSurface, outline, tint) in [
    (
      Brightness.light,
      Colors.white,
      Colors.black,
      const Color(0xffEBEBEB),
      const Color(0xffEAF8EA),
    ),
    (
      Brightness.dark,
      const Color(0xff2B2B2B),
      Colors.white,
      const Color(0xff3F3F3F),
      const Color(0xff2C412C),
    ),
  ]) {
    test('styles use their ${brightness.name} colors', () {
      BaseStandardToastStyle create(StandardStyle style) =>
          StandardToastStyleFactory.createStyle(
            style: style,
            type: ToastificationType.success,
            brightness: brightness,
          );

      for (final style in [
        create(StandardStyle.flat),
        create(StandardStyle.minimal),
        create(StandardStyle.simple),
      ]) {
        expect(style.backgroundColor, surface);
        expect(style.foregroundColor, onSurface);
        expect(style.borderSide.color, outline);
      }

      final flatColored = create(StandardStyle.flatColored);
      expect(flatColored.backgroundColor, isSameColorAs(tint));
      expect(flatColored.foregroundColor, onSurface);
    });
  }
}
