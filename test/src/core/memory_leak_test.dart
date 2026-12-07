import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

/// These tests are checked by `test/flutter_test_config.dart`, which enables
/// leak tracking for every `testWidgets`. A leaked `CurvedAnimation`,
/// `OverlayEntry` or `ValueNotifier` fails the test file in `tearDownAll`.
void main() {
  Future<BuildContext> pumpApp(WidgetTester tester) async {
    late BuildContext context;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (BuildContext ctx) {
              context = ctx;
              return const SizedBox.expand();
            },
          ),
        ),
      ),
    );
    return context;
  }

  /// Runs [body], then removes everything it left on screen while the overlay
  /// is still mounted. Disposing after the test ends would be too late for leak
  /// tracking.
  Future<void> runToastTest(
    WidgetTester tester,
    Future<void> Function(BuildContext context) body,
  ) async {
    final context = await pumpApp(tester);
    try {
      await body(context);
    } finally {
      toastification.dismissAll(delayForAnimation: false);
      // The item and the overlay entry are disposed after this delay.
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pumpAndSettle();
    }
  }

  testWidgets('a toast that closes by itself leaves nothing behind', (
    tester,
  ) async {
    await runToastTest(tester, (context) async {
      toastification.show(
        context: context,
        alignment: Alignment.topRight,
        title: const Text('Auto close'),
        animationDuration: const Duration(milliseconds: 100),
        autoCloseDuration: const Duration(seconds: 1),
      );
      await tester.pumpAndSettle();
      expect(find.text('Auto close'), findsOneWidget);

      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(find.text('Auto close'), findsNothing);
    });
  });

  testWidgets('a toast with a progress bar leaves nothing behind', (
    tester,
  ) async {
    await runToastTest(tester, (context) async {
      final item = toastification.show(
        context: context,
        alignment: Alignment.topRight,
        title: const Text('Progress'),
        animationDuration: const Duration(milliseconds: 100),
        showProgressBar: true,
      );
      await tester.pumpAndSettle();
      expect(find.text('Progress'), findsOneWidget);

      toastification.dismiss(item);
      await tester.pumpAndSettle();
      expect(find.text('Progress'), findsNothing);
    });
  });

  testWidgets('removing the app with a visible toast leaves nothing behind', (
    tester,
  ) async {
    final context = await pumpApp(tester);
    toastification.show(
      context: context,
      alignment: Alignment.topRight,
      title: const Text('Visible'),
      autoCloseDuration: const Duration(seconds: 10),
    );
    await tester.pumpAndSettle();
    expect(find.text('Visible'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('removing ToastificationWrapper with a visible toast leaves '
      'nothing behind', (tester) async {
    late BuildContext context;
    await tester.pumpWidget(
      ToastificationWrapper(
        child: MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (BuildContext ctx) {
                context = ctx;
                return const SizedBox.expand();
              },
            ),
          ),
        ),
      ),
    );
    toastification.show(
      context: context,
      title: const Text('Wrapped'),
      autoCloseDuration: const Duration(seconds: 10),
    );
    await tester.pumpAndSettle();
    expect(find.text('Wrapped'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('removing the app before the toast is displayed leaves nothing '
      'behind', (tester) async {
    final context = await pumpApp(tester);
    toastification.show(
      context: context,
      alignment: Alignment.topRight,
      title: const Text('Pending'),
      autoCloseDuration: const Duration(seconds: 10),
    );

    // no frame in between: the toast is still pending.
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('showing and dismissing several toasts leaves nothing behind', (
    tester,
  ) async {
    await runToastTest(tester, (context) async {
      final items = [
        for (var i = 0; i < 3; i++)
          toastification.show(
            context: context,
            alignment: Alignment.topRight,
            title: Text('Toast $i'),
            animationDuration: const Duration(milliseconds: 100),
          ),
      ];
      await tester.pumpAndSettle();
      expect(find.text('Toast 0'), findsOneWidget);

      for (final item in items) {
        toastification.dismiss(item);
      }
      await tester.pumpAndSettle();
      for (var i = 0; i < 3; i++) {
        expect(find.text('Toast $i'), findsNothing);
      }
    });
  });
}
