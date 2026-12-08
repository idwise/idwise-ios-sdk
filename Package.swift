// swift-tools-version: 5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

// swift-tools-version: 5.10

import PackageDescription

let checksumForShield = "595b5e630c5c78b0a3f740b30a0039bc3444749ae95ce5cabd9bf82f05441b31"
let checksumForIDWise = "59e412c7ab5b6964963a3742f6b3523cc864fbef1a584790e59ecb23089e6f8c"

let shieldVersion = "1-5-57"
let idwiseSDKVersion = "7.2.2"

let package = Package(
    name: "IDWise",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "IDWise",
            targets: ["IDWiseTarget"])
    ],
    dependencies: [
        .package(url: "https://github.com/krzyzanowskim/OpenSSL.git", exact: "3.6.2000"),
        .package(url: "https://github.com/fingerprintjs/fingerprintjs-pro-ios.git", "2.12.0"..<"3.0.0")
    ],
    targets: [
        .binaryTarget(
            name: "ShieldFraud",
            url: "https://s3.amazonaws.com/cashshield-sdk/shield-ptr-ios-swift-\(shieldVersion).zip",
            checksum: checksumForShield
        ),
        .binaryTarget(
            name: "IDWiseSDK",
            url: "https://mobile-sdk.idwise.ai/ios/\(idwiseSDKVersion)/IDWiseSDK.xcframework.zip",
            checksum: checksumForIDWise
        ),

        // Wrapper Target to Link Dependencies
        .target(
            name: "IDWiseTarget",
            dependencies: [
                "IDWiseSDK",
                "ShieldFraud",
                .product(name: "FingerprintPro", package: "fingerprintjs-pro-ios"),
                .product(name: "OpenSSL", package: "OpenSSL")
            ],
            path: "Sources/IDWiseTarget"
        ),
    ],
    swiftLanguageVersions: [.v5]
)
