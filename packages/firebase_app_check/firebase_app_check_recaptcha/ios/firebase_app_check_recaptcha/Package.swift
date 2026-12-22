// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

// Copyright 2026, the Chromium project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import PackageDescription

let package = Package(
  name: "firebase_app_check_recaptcha",
  platforms: [
    .iOS("15.0")
  ],
  products: [
    .library(name: "firebase-app-check-recaptcha", targets: ["firebase_app_check_recaptcha"])
  ],
  dependencies: [
    .package(
      url: "https://github.com/GoogleCloudPlatform/recaptcha-enterprise-mobile-sdk.git",
      from: "18.0.0"
    ),
    .package(name: "FlutterFramework", path: "../FlutterFramework"),
  ],
  targets: [
    .target(
      name: "firebase_app_check_recaptcha",
      dependencies: [
        .product(name: "RecaptchaEnterprise", package: "recaptcha-enterprise-mobile-sdk"),
        .product(name: "FlutterFramework", package: "FlutterFramework"),
      ]
    )
  ]
)
