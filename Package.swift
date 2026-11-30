// swift-tools-version: 5.5

import PackageDescription

let releaseBase = "https://github.com/FeltClinic/felt-embedded-care-ios/releases/download/v1.21.0"

let package = Package(
    name: "FeltEmbeddedCare",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "FeltEmbeddedCare",
            targets: ["FeltEmbeddedCare", "FeltDependencies"]
        ),
    ],
    targets: [
        .binaryTarget(
            name: "FeltEmbeddedCare",
            url: "\(releaseBase)/FeltEmbeddedCare.xcframework.zip",
            checksum: "c5b671af46083956df848339039eb0ea36fa8f2ab1ac3e936c1873b7b3556bfb"
        ),
        .binaryTarget(
            name: "Capacitor",
            url: "\(releaseBase)/Capacitor.xcframework.zip",
            checksum: "3bdc75b6df38ad1d078b9bb92da165c6c86884b3e784e87967eaf54289755821"
        ),
        .binaryTarget(
            name: "Cordova",
            url: "\(releaseBase)/Cordova.xcframework.zip",
            checksum: "06b8373df6a85d87c4504c6dfb2ad4e539327669702e3b60971c4e865e0d5233"
        ),
        .target(
            name: "FeltDependencies",
            dependencies: ["Capacitor", "Cordova"]
        ),
    ]
)
