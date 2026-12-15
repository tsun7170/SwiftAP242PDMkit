// swift-tools-version:6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "SwiftAP242PDMkit",
  platforms: [
    .macOS(.v26),
    .iOS(.v26),
    .visionOS(.v26)
  ],
  products: [
    .library(
      name: "SwiftAP242PDMkit",
      targets: ["SwiftAP242PDMkit"]),
  ],
  dependencies: [
    .package(url: "https://github.com/tsun7170/SwiftSDAIcore", from: "2.3.0"),
    .package(url: "https://github.com/tsun7170/SwiftSDAIap242ed4", from: "2.3.0"),
  ],
  targets: [
    // Shim: the only target that knows about SwiftSDAIap242ed4.
    // To switch to another package, change this dependency and the
    // single @_exported import line in Sources/SwiftSDAIapPDM/Export.swift.
    .target(
      name: "SwiftSDAIapPDM",
      dependencies: [
        .product(name: "SwiftSDAIap242ed4", package: "SwiftSDAIap242ed4")
      ]
    ),

      .target(
        name: "SwiftAP242PDMkit",
        dependencies: [
          "SwiftSDAIcore",
          "SwiftSDAIapPDM"
        ],
        swiftSettings: [
          .swiftLanguageMode(.v6),
          // Makes a plain `import` internal by default, so the compiler flags
          // any dependency type that leaks into your public API.
          // Remove this line if it produces too many errors at first.
            .enableUpcomingFeature("InternalImportsByDefault")
        ]
      ),

      .testTarget(
        name: "SwiftAP242PDMkitTests",
        dependencies: ["SwiftAP242PDMkit"]),
  ]
)
