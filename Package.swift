// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "TelnyxSharedModule",
    platforms: [.iOS(.v12)],
    products: [.library(name: "TelnyxSharedModule", targets: ["TelnyxSharedModule"])],
    targets: [.binaryTarget(name: "TelnyxSharedModule", url: "https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.5/TelnyxSharedModule-0.2.5.xcframework.zip", checksum: "fde7218c2004b0dccea2ae646fe4810f9615019ff73df22bc8e4523dfbde4fc8")]
)
