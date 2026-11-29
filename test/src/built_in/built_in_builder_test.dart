import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

void main() {
  testWidgets('a visible toast follows themeMode unless it has a brightness', (
    tester,
  ) async {
    // shows its brightness, and is rebuilt only when the toast theme changes.
    Widget title(String name) => Builder(
      builder: (context) {
        final toastStyle = ToastificationTheme.of(context).toastStyle!;
        return Text('$name: ${toastStyle.brightness.name}');
      },
    );

    // one app instance isn't rebuilt, so only the config reaches the toasts.
    final app = MaterialApp(
      theme: ThemeData.dark(),
      home: BuiltInToastBuilder(
        type: null,
        style: null,
        direction: null,
        title: title('direct'),
        onCloseTap: () {},
        showProgressBar: false,
        closeButton: const ToastCloseButton(),
      ),
    );

    await tester.pumpWidget(ToastificationWrapper(child: app));
    toastification.show(title: title('dark'), brightness: Brightness.dark);
    toastification.show(title: title('light'), brightness: Brightness.light);
    toastification.show(title: title('config'));
    await tester.pumpAndSettle();

    expect(find.text('direct: light'), findsOneWidget);
    expect(find.text('dark: dark'), findsOneWidget);
    expect(find.text('light: light'), findsOneWidget);
    expect(find.text('config: light'), findsOneWidget);

    await tester.pumpWidget(
      ToastificationWrapper(
        config: const ToastificationConfig(
          themeMode: ToastificationThemeMode.followAppTheme,
        ),
        child: app,
      ),
    );

    expect(find.text('direct: light'), findsOneWidget);
    expect(find.text('light: light'), findsOneWidget);
    expect(find.text('config: dark'), findsOneWidget);

    toastification.dismissAll(delayForAnimation: false);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
  });

  test('themeMode resolves light and dark without the app theme', () {
    const light = ToastificationThemeMode.light;
    const dark = ToastificationThemeMode.dark;

    expect(light.resolve(ThemeData.dark()), Brightness.light);
    expect(dark.resolve(ThemeData.light()), Brightness.dark);
  });
}
