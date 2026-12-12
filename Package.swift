// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "TelnyxSharedModule",
    platforms: [.iOS(.v12)],
    products: [.library(name: "TelnyxSharedModule", targets: ["TelnyxSharedModule"])],
    targets: [.binaryTarget(name: "TelnyxSharedModule", url: "https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.13/TelnyxSharedModule-0.2.13.xcframework.zip", checksum: "ad2b6ee9825ef4430e225a73001170693aecd120473ca55c3cf9c574ce0231ae")]
)
