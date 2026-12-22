// Copyright 2026 The Chromium Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import Flutter

/// Does nothing at runtime. The package only links the reCAPTCHA Enterprise
/// SDK, which firebase_app_check looks up when it is present.
public class FirebaseAppCheckRecaptchaPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {}
}
