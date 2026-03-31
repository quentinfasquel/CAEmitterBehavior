// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import CompilerPluginSupport
import PackageDescription

let package = Package(
    name: "CAEmitterBehavior",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
    ],
    products: [
        .library(
            name: "CAEmitterBehavior",
            targets: ["CAEmitterBehaviorBuiltins"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/swiftlang/swift-syntax.git", from: "601.0.0-latest"),
    ],
    targets: [
        .target(
            name: "CAEmitterBehaviorProxy",
            publicHeadersPath: "."
        ),
        .target(
            name: "CAEmitterBehavior",
            dependencies: ["CAEmitterBehaviorProxy"]
        ),
        .target(
            name: "CAEmitterBehaviorBuiltins",
            dependencies: [
                "CAEmitterBehavior",
                "CAEmitterBehaviorBuiltinsMacros"
            ],
        ),
        .target(
            name: "CAEmitterBehaviorBuiltinsMacros",
            dependencies: [
                "CAEmitterBehavior",
                "CAEmitterBehaviorBuiltinsMacrosCore"
            ]
        ),
        .macro(
            name: "CAEmitterBehaviorBuiltinsMacrosCore",
            dependencies: [
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
    ]
)
