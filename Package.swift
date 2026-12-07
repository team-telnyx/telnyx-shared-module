// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "TelnyxSharedModule",
    platforms: [.iOS(.v12)],
    products: [.library(name: "TelnyxSharedModule", targets: ["TelnyxSharedModule"])],
    targets: [.binaryTarget(name: "TelnyxSharedModule", url: "https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.8/TelnyxSharedModule-0.2.8.xcframework.zip", checksum: "30b80ec2767da3c71cc13f2c4d6fc7e941463e30e0c7003dad741ab49d09380c")]
)
