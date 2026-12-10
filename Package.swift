// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "TelnyxSharedModule",
    platforms: [.iOS(.v12)],
    products: [.library(name: "TelnyxSharedModule", targets: ["TelnyxSharedModule"])],
    targets: [.binaryTarget(name: "TelnyxSharedModule", url: "https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.10/TelnyxSharedModule-0.2.10.xcframework.zip", checksum: "317d341a6d6343270527657bab702603a458947eeaf78eeb29283eb79bf768ef")]
)
