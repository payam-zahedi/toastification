import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

void main() {
  group('BuiltInToastBuilder - themeMode', () {
    Future<Brightness> pumpToastBrightness(
      WidgetTester tester, {
      required ThemeData appTheme,
      ToastificationConfig? config,
    }) async {
      final toast = BuiltInToastBuilder(
        type: ToastificationType.info,
        style: ToastificationStyle.flat,
        direction: TextDirection.ltr,
        title: const Text('title'),
        onCloseTap: () {},
        showProgressBar: false,
        closeButton: const ToastCloseButton(),
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: appTheme,
          home: Material(
            child: config == null
                ? toast
                : ToastificationConfigProvider(config: config, child: toast),
          ),
        ),
      );
      // MaterialApp animates a theme change.
      await tester.pumpAndSettle();

      final context = tester.element(find.text('title'));
      return ToastificationTheme.of(context).toastStyle!.brightness;
    }

    testWidgets('stays light in a dark app by default', (tester) async {
      final brightness = await pumpToastBrightness(
        tester,
        appTheme: ThemeData.dark(),
      );

      expect(brightness, Brightness.light);
    });

    testWidgets('dark ignores a light app', (tester) async {
      final brightness = await pumpToastBrightness(
        tester,
        appTheme: ThemeData.light(),
        config: const ToastificationConfig(
          themeMode: ToastificationThemeMode.dark,
        ),
      );

      expect(brightness, Brightness.dark);
    });

    testWidgets('followAppTheme follows the app brightness', (tester) async {
      const config = ToastificationConfig(
        themeMode: ToastificationThemeMode.followAppTheme,
      );

      expect(
        await pumpToastBrightness(
          tester,
          appTheme: ThemeData.dark(),
          config: config,
        ),
        Brightness.dark,
      );
      expect(
        await pumpToastBrightness(
          tester,
          appTheme: ThemeData.light(),
          config: config,
        ),
        Brightness.light,
      );
    });
  });

  testWidgets('show - brightness wins over themeMode for that toast only', (
    tester,
  ) async {
    await tester.pumpWidget(
      const ToastificationWrapper(
        config: ToastificationConfig(themeMode: ToastificationThemeMode.dark),
        child: MaterialApp(home: SizedBox()),
      ),
    );

    toastification.show(
      title: const Text('light'),
      brightness: Brightness.light,
    );
    toastification.show(title: const Text('config'));
    await tester.pumpAndSettle();

    Brightness brightnessOf(String title) =>
        ToastificationTheme.of(tester.element(find.text(title)))
            .toastStyle!
            .brightness;

    expect(brightnessOf('light'), Brightness.light);
    expect(brightnessOf('config'), Brightness.dark);

    toastification.dismissAll(delayForAnimation: false);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
  });
}
