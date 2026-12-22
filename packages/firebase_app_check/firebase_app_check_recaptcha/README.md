# Firebase App Check reCAPTCHA for Flutter

Adds the native reCAPTCHA Enterprise SDKs that `AndroidReCaptchaProvider` and
`AppleReCaptchaProvider` from
[`firebase_app_check`](https://pub.dev/packages/firebase_app_check) need.

`firebase_app_check` does not include these SDKs, so apps that use another
provider do not ship them. The web providers do not need this package.

## Usage

Add the package next to `firebase_app_check`:

```bash
flutter pub add firebase_app_check_recaptcha
```

There is no Dart API to call. Activate App Check as usual:

```dart
await FirebaseAppCheck.instance.activate(
  providerAndroid: const AndroidReCaptchaProvider('android-site-key'),
  providerApple: const AppleReCaptchaProvider('ios-site-key'),
);
```

## Issues and feedback

Please file FlutterFire specific issues, bugs, or feature requests in our [issue tracker](https://github.com/firebase/flutterfire/issues/new).
