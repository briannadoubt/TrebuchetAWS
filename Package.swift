// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "TrebuchetAWS",
    platforms: [
        .macOS(.v15),
        .iOS(.v17),
        .tvOS(.v17),
        .watchOS(.v10),
    ],
    products: [
        .library(
            name: "TrebuchetAWS",
            targets: ["TrebuchetAWS"]
        ),
    ],
    dependencies: [
        .package(path: "../Trebuchet"),
        .package(url: "https://github.com/apple/swift-crypto.git", from: "3.0.0"),
        .package(url: "https://github.com/soto-project/soto.git", from: "7.0.0"),
    ],
    targets: [
        .target(
            name: "TrebuchetAWS",
            dependencies: [
                .product(name: "Trebuchet", package: "Trebuchet"),
                .product(name: "TrebuchetCloud", package: "Trebuchet"),
                .product(name: "TrebuchetObservability", package: "Trebuchet"),
                .product(name: "Crypto", package: "swift-crypto"),
                .product(name: "SotoDynamoDB", package: "soto"),
                .product(name: "SotoServiceDiscovery", package: "soto"),
                .product(name: "SotoCloudWatch", package: "soto"),
                .product(name: "SotoLambda", package: "soto"),
                .product(name: "SotoIAM", package: "soto"),
                .product(name: "SotoApiGatewayManagementApi", package: "soto"),
            ]
        ),
        .testTarget(
            name: "TrebuchetAWSTests",
            dependencies: ["TrebuchetAWS"]
        ),
    ]
)
