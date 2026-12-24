// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let version = "1.5.5"
let package = Package(
    name: "ZohoGCSDK",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "ZohoGCSDK",
            targets: ["ZohoGCSDK", "ZDChat", "ZohoGCSDKPackage"])
    ],
    dependencies: [
        .package(url: "https://github.com/zoho/ZohoDeskPlatformUIKit.git", exact: "2.1.0-beta.2"),
        .package(url: "https://github.com/zoho/ZDHelperKit-iOS.git", exact: "2.1.0")
    ],
    targets: [
        // Not published as Swift packages, so they are pulled straight from Maven.
        .binaryTarget(name: "ZohoGCSDK", url: "https://maven.zohodl.com/ZohoDesk/ZohoGC/iOS/\(version)/ZohoGCSDK.zip", checksum: "5000de29b4e291c33df61bb1a5b343cebbe5a3efaca57f4fa62e44bccdef2a06"),
        .binaryTarget(name: "ZDChat", url: "https://maven.zohodl.com/ZohoDesk/ZohoGC/iOS/2.6.3/ZDChat.zip", checksum: "2d740f363e580b29c733ac74c3211920fd58450ee2df31a2a222b25841ee696b"),

        // Links the published Swift package dependencies.
        .target(
            name: "ZohoGCSDKPackage",
            dependencies: [
                .product(name: "ZohoDeskPlatformUIKit", package: "ZohoDeskPlatformUIKit"),
                .product(name: "ZDMediaPickerSDK", package: "ZohoDeskPlatformUIKit"),
                .product(name: "ZohoDeskPlatformDataBridge", package: "ZohoDeskPlatformUIKit"),
                .product(name: "ZDHelperKit", package: "ZDHelperKit-iOS")
            ]
        )
    ]
)
