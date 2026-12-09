// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "TelnyxSharedModule",
    platforms: [.iOS(.v12)],
    products: [.library(name: "TelnyxSharedModule", targets: ["TelnyxSharedModule"])],
    targets: [.binaryTarget(name: "TelnyxSharedModule", url: "https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.9/TelnyxSharedModule-0.2.9.xcframework.zip", checksum: "744ade50abb07d0001dd6191186c436f95ba780c1d59fca6dc949220f2cb538b")]
)
