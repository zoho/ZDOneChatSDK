// swift-tools-version:5.3
// Swift Package Manager manifest for ZDOneChatSDK 1.5.5.
// Mirrors native/PublicPod/ZDOneChatSDK.podspec: the SDK and its dependencies are
// distributed as prebuilt XCFrameworks. Refresh checksums with SPM/update_checksums.sh.

import PackageDescription

let package = Package(
    name: "ZDOneChatSDK",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "ZDOneChatSDK",
            targets: [
                "ZDOneChatSDK",
                "ZDChat",
                "ZDHelperKit",
                "ZDMediaPickerSDK",
                "ZohoDeskPlatformDataBridge",
                "ZohoDeskPlatformUIKit",
                "ZohoPubSubSDK"
            ]
        )
    ],
    targets: [
        // ZDOneChatSDK 1.5.5
        .binaryTarget(
            name: "ZDOneChatSDK",
            url: "https://maven.zohodl.com/ZohoDesk/ZohoGC/iOS/1.5.5/ZDOneChatSDK.zip",
            checksum: "1b39ea58d638cba675866793972f782204fd45ab64549d3b497966a6c368f5de"
        ),
        // ZDChat 2.6.3
        .binaryTarget(
            name: "ZDChat",
            url: "https://maven.zohodl.com/ZohoDesk/ZohoGC/iOS/2.6.3/ZDChat.zip",
            checksum: "2d740f363e580b29c733ac74c3211920fd58450ee2df31a2a222b25841ee696b"
        ),
        // ZDHelperKit 2.1.0
        .binaryTarget(
            name: "ZDHelperKit",
            url: "https://static.zohocdn.com/zohodeskmobile/ZDHelperKit/iOS/2.1.0/ZDHelperKit.zip",
            checksum: "53f112901e0b6f7ce73c8062e38d1578c22fe042df3855d79badfc23efd18277"
        ),
        // ZDMediaPickerSDK 1.1.0
        .binaryTarget(
            name: "ZDMediaPickerSDK",
            url: "https://maven.zohodl.com/ZohoDesk/ZDMediaPickerSDK/iOS/1.1.0/XCFramework.zip",
            checksum: "f958c5a8bbf8e18763fc4061b98a230b97bb3afc5146fa23eeb66dc5c20bbb0a"
        ),
        // ZohoDeskPlatformDataBridge 2.1.0-beta.2
        .binaryTarget(
            name: "ZohoDeskPlatformDataBridge",
            url: "https://maven.zohodl.com/ZohoDesk/ZohoDeskPlatformDataBridge/iOS/2.1.0-beta.2/ZDPDataBridge.zip",
            checksum: "13e9b88b9a901bd58332d42427668e3f7e18c78f6509914ec4813dff08fe941c"
        ),
        // ZohoDeskPlatformUIKit 2.1.0-beta.2
        .binaryTarget(
            name: "ZohoDeskPlatformUIKit",
            url: "https://maven.zohodl.com/ZohoDesk/ZohoDeskPlatformUIKit/iOS/2.1.0-beta.2/ZDPUIBuilder.zip",
            checksum: "a7d6d51c2ac30951a0002afeea6661b898fece7c597ca659ea5744ccbefe116e"
        ),
        // ZohoPubSubSDK 1.3.0
        .binaryTarget(
            name: "ZohoPubSubSDK",
            url: "https://maven.zohodl.com/ZohoDesk/ZohoPubSubSDK/iOS/1.3.0/framework/ZohoPubSubSDK.zip",
            checksum: "7bac396e2ae30ea50186aed8f7d2bbfff23f71a5974c38bd05e372116f65912f"
        )
    ]
)
