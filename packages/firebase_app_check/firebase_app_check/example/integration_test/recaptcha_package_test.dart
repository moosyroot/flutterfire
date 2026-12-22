// Fork-only probe; not part of the pull request.
// ignore_for_file: do_not_use_environment, avoid_print
import 'dart:io';

import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_app_check_example/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

const hasPackage = bool.fromEnvironment('HAS_PACKAGE');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  test('reCAPTCHA provider, package present: $hasPackage', () async {
    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    } on FirebaseException catch (e) {
      if (e.code != 'duplicate-app') rethrow;
    }

    Object? activateError;
    Object? tokenError;
    try {
      await FirebaseAppCheck.instance.activate(
        providerAndroid: const AndroidReCaptchaProvider('dummy-key'),
        providerApple: const AppleReCaptchaProvider('dummy-key'),
      );
    } catch (e) {
      activateError = e;
    }
    if (activateError == null) {
      try {
        await FirebaseAppCheck.instance
            .getToken(true)
            .timeout(const Duration(seconds: 40));
      } catch (e) {
        tokenError = e;
      }
    }
    print('PROBE activateError=$activateError');
    print('PROBE tokenError=$tokenError');

    const name = 'firebase_app_check_recaptcha';
    if (hasPackage) {
      expect(activateError, isNull);
      // The key is fake, so a token error is expected, but not ours.
      expect('$tokenError', isNot(contains(name)));
    } else {
      expect(
        '${Platform.isAndroid ? activateError : tokenError}',
        contains(name),
      );
    }
  });
}
