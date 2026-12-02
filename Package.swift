// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "TelnyxSharedModule",
    platforms: [.iOS(.v12)],
    products: [.library(name: "TelnyxSharedModule", targets: ["TelnyxSharedModule"])],
    targets: [.binaryTarget(name: "TelnyxSharedModule", url: "https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.4/TelnyxSharedModule-0.2.4.xcframework.zip", checksum: "91790ffb4912f3bbeaf3e95134b41c82b00b09f01f05d1395541ae1b08e1e866")]
)
