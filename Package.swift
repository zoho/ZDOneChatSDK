// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let version = "1.5.5"
let package = Package(
    name: "ZDOneChatSDK",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "ZDOneChatSDK",
            targets: ["ZDOneChatSDK", "ZDChat", "ZohoPubSubSDK", "ZDOneChatSDKPackage"])
    ],
    dependencies: [
        .package(url: "https://github.com/zoho/ZohoDeskPlatformUIKit.git", exact: "2.1.0-beta.2"),
        .package(url: "https://github.com/zoho/ZDHelperKit-iOS.git", exact: "2.1.0")
    ],
    targets: [
        // Not published as Swift packages, so they are pulled straight from Maven.
        .binaryTarget(name: "ZDOneChatSDK", url: "https://maven.zohodl.com/ZohoDesk/ZohoGC/iOS/\(version)/ZDOneChatSDK.zip", checksum: "1b39ea58d638cba675866793972f782204fd45ab64549d3b497966a6c368f5de"),
        .binaryTarget(name: "ZDChat", url: "https://maven.zohodl.com/ZohoDesk/ZohoGC/iOS/2.6.3/ZDChat.zip", checksum: "2d740f363e580b29c733ac74c3211920fd58450ee2df31a2a222b25841ee696b"),
        .binaryTarget(name: "ZohoPubSubSDK", url: "https://maven.zohodl.com/ZohoDesk/ZohoPubSubSDK/iOS/1.3.0/framework/ZohoPubSubSDK.zip", checksum: "7bac396e2ae30ea50186aed8f7d2bbfff23f71a5974c38bd05e372116f65912f"),

        // Links the published Swift package dependencies.
        .target(
            name: "ZDOneChatSDKPackage",
            dependencies: [
                .product(name: "ZohoDeskPlatformUIKit", package: "ZohoDeskPlatformUIKit"),
                .product(name: "ZDMediaPickerSDK", package: "ZohoDeskPlatformUIKit"),
                .product(name: "ZohoDeskPlatformDataBridge", package: "ZohoDeskPlatformUIKit"),
                .product(name: "ZDHelperKit", package: "ZDHelperKit-iOS")
            ]
        )
    ]
)
