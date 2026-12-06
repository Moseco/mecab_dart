// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "mecab_dart",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        // Dynamic so the FFI functions (initMecab, parse, ...) are exported from a
        // loaded framework that Dart finds with DynamicLibrary.process(), rather than
        // being linked into the app binary where release stripping can remove them.
        .library(name: "mecab-dart", type: .dynamic, targets: ["mecab_dart"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "mecab_dart",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            cSettings: [
                .headerSearchPath("include/mecab_dart")
            ]
        )
    ],
    // Matches the C++ standard the CocoaPods build has always used.
    cxxLanguageStandard: .gnucxx14
)
