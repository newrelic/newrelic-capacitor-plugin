// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "NewrelicNewrelicCapacitorPlugin",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "NewrelicNewrelicCapacitorPlugin",
            targets: ["NewrelicNewrelicCapacitorPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/newrelic/newrelic-ios-agent-spm.git", from: "7.7.10")
    ],
    targets: [
        .target(
            name: "NewrelicNewrelicCapacitorPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "NewRelic", package: "newrelic-ios-agent-spm")
            ],
            path: "ios/Plugin",
            exclude: [
                "Info.plist",
                "NewRelicCapacitorPluginPlugin.m",
                "NewRelicCapacitorPluginPlugin.h",
                "Public"
            ],
            sources: [
                "NewRelicCapacitorPlugin.swift",
                "NewRelicCapacitorPluginPlugin.swift"
            ]
        )
    ]
)
