// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "TelnyxSharedModule",
    platforms: [.iOS(.v12)],
    products: [.library(name: "TelnyxSharedModule", targets: ["TelnyxSharedModule"])],
    targets: [.binaryTarget(name: "TelnyxSharedModule", url: "https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.11/TelnyxSharedModule-0.2.11.xcframework.zip", checksum: "7b5b03bf845916157ff9aede5afe97ce4262073cb8a41c81df374bb1ce075869")]
)
