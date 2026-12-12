// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "TelnyxSharedModule",
    platforms: [.iOS(.v12)],
    products: [.library(name: "TelnyxSharedModule", targets: ["TelnyxSharedModule"])],
    targets: [.binaryTarget(name: "TelnyxSharedModule", url: "https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.14/TelnyxSharedModule-0.2.14.xcframework.zip", checksum: "6308e44a1d987ee01edd777ce3cd3b479e6b14c411dd3c47368b8c969ae3c27d")]
)
