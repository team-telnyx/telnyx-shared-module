// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "TelnyxSharedModule",
    platforms: [.iOS(.v12)],
    products: [.library(name: "TelnyxSharedModule", targets: ["TelnyxSharedModule"])],
    targets: [.binaryTarget(name: "TelnyxSharedModule", url: "https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.7/TelnyxSharedModule-0.2.7.xcframework.zip", checksum: "cc3af1fc00f3881a8642dc27858257f399bd5f83acb1d73296688949315299cb")]
)
