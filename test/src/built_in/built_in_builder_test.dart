import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

void main() {
  // shows its brightness, and is rebuilt only when the toast theme changes.
  Widget title(String name) => Builder(
    builder: (context) {
      final toastStyle = ToastificationTheme.of(context).toastStyle!;
      return Text('$name: ${toastStyle.brightness.name}');
    },
  );

  Future<void> clearToasts(WidgetTester tester) async {
    toastification.dismissAll(delayForAnimation: false);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
  }

  testWidgets('BuiltInToastBuilder stays light in a dark app', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.dark(),
        home: BuiltInToastBuilder(
          type: ToastificationType.info,
          style: ToastificationStyle.flat,
          direction: TextDirection.ltr,
          title: title('toast'),
          onCloseTap: () {},
          showProgressBar: false,
          closeButton: const ToastCloseButton(),
        ),
      ),
    );

    expect(find.text('toast: light'), findsOneWidget);
  });

  testWidgets('show stays light in a dark app by default', (tester) async {
    await tester.pumpWidget(
      ToastificationWrapper(
        child: MaterialApp(theme: ThemeData.dark(), home: const SizedBox()),
      ),
    );
    toastification.show(title: title('toast'));
    await tester.pumpAndSettle();

    expect(find.text('toast: light'), findsOneWidget);

    await clearToasts(tester);
  });

  testWidgets('a visible toast follows the app with followAppTheme', (
    tester,
  ) async {
    Future<void> pumpApp(ThemeData theme) async {
      await tester.pumpWidget(
        ToastificationWrapper(
          config: const ToastificationConfig(
            themeMode: ToastificationThemeMode.followAppTheme,
          ),
          child: MaterialApp(theme: theme, home: const SizedBox()),
        ),
      );
      // MaterialApp animates a theme change.
      await tester.pumpAndSettle();
    }

    await pumpApp(ThemeData.dark());
    toastification.show(title: title('toast'));
    await tester.pumpAndSettle();

    expect(find.text('toast: dark'), findsOneWidget);

    await pumpApp(ThemeData.light());

    expect(find.text('toast: light'), findsOneWidget);

    await clearToasts(tester);
  });

  testWidgets('a visible toast follows themeMode unless it has a brightness', (
    tester,
  ) async {
    // a const app isn't rebuilt, so only the config reaches the toasts.
    Future<void> pumpApp(ToastificationThemeMode themeMode) async {
      await tester.pumpWidget(
        ToastificationWrapper(
          config: ToastificationConfig(themeMode: themeMode),
          child: const MaterialApp(home: SizedBox()),
        ),
      );
      await tester.pumpAndSettle();
    }

    await pumpApp(ToastificationThemeMode.light);
    toastification.show(title: title('a'), brightness: Brightness.dark);
    toastification.show(title: title('b'), brightness: Brightness.light);
    toastification.show(title: title('c'));
    await tester.pumpAndSettle();

    expect(find.text('a: dark'), findsOneWidget);
    expect(find.text('b: light'), findsOneWidget);
    expect(find.text('c: light'), findsOneWidget);

    await pumpApp(ToastificationThemeMode.dark);

    expect(find.text('a: dark'), findsOneWidget);
    expect(find.text('b: light'), findsOneWidget);
    expect(find.text('c: dark'), findsOneWidget);

    await clearToasts(tester);
  });
}
