// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "TelnyxSharedModule",
    platforms: [.iOS(.v12)],
    products: [.library(name: "TelnyxSharedModule", targets: ["TelnyxSharedModule"])],
    targets: [.binaryTarget(name: "TelnyxSharedModule", url: "https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.6/TelnyxSharedModule-0.2.6.xcframework.zip", checksum: "63c22b4acb9f5d48c0ecdb2a338f5eb98135e392ef6746bc946ce768f9b21987")]
)
