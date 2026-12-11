// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "TelnyxSharedModule",
    platforms: [.iOS(.v12)],
    products: [.library(name: "TelnyxSharedModule", targets: ["TelnyxSharedModule"])],
    targets: [.binaryTarget(name: "TelnyxSharedModule", url: "https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.12/TelnyxSharedModule-0.2.12.xcframework.zip", checksum: "aecefb2daf537c18ce7687a026e9e42fd4b61efc1c6721461007821c65266bb7")]
)
