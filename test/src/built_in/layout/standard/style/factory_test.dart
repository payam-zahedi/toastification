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

  group('StandardToastStyleFactory - brightness', () {
    BaseStandardToastStyle createStyle(
      StandardStyle style,
      Brightness brightness,
    ) {
      return StandardToastStyleFactory.createStyle(
        style: style,
        type: ToastificationType.success,
        brightness: brightness,
      );
    }

    const neutralStyles = [
      StandardStyle.flat,
      StandardStyle.minimal,
      StandardStyle.simple,
    ];

    test('uses the light colors', () {
      for (final style in neutralStyles) {
        final toastStyle = createStyle(style, Brightness.light);

        expect(toastStyle.backgroundColor, Colors.white);
        expect(toastStyle.foregroundColor, Colors.black);
        expect(toastStyle.borderSide.color, const Color(0xffEBEBEB));
      }

      final flatColored = createStyle(
        StandardStyle.flatColored,
        Brightness.light,
      );
      expect(flatColored.backgroundColor, flatColored.primaryColor.shade50);
      expect(flatColored.foregroundColor, Colors.black);
    });

    test('uses the dark colors', () {
      for (final style in neutralStyles) {
        final toastStyle = createStyle(style, Brightness.dark);

        expect(toastStyle.backgroundColor, const Color(0xff2B2B2B));
        expect(toastStyle.foregroundColor, Colors.white);
        expect(toastStyle.borderSide.color, const Color(0xff3F3F3F));
      }

      final flatColored = createStyle(
        StandardStyle.flatColored,
        Brightness.dark,
      );
      expect(
        flatColored.backgroundColor,
        isSameColorAs(const Color(0xff2C412C)),
      );
      expect(flatColored.foregroundColor, Colors.white);
    });
  });
}
