import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:leak_tracker_flutter_testing/leak_tracker_flutter_testing.dart';

/// Enables leak tracking for every `testWidgets` of the package.
///
/// A test fails when an object created during it is not disposed, or when a
/// disposed object is not garbage collected. To opt out of leak tracking for a
/// single test, pass `experimentalLeakTesting: LeakTesting.settings.withIgnoredAll()`.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  // Leak tracking is not supported on the web.
  if (!kIsWeb) {
    LeakTesting.enable();
    LeakTesting.settings = LeakTesting.settings.withIgnored(
      createdByTestHelpers: true,
    );
  }
  await testMain();
}
