// swift-tools-version:5.9
import PackageDescription

let package = Package(
  name: "VinKit",
  platforms: [.iOS("15.1")],
  products: [
    .library(name: "VinKit", targets: ["VinKit"]),
    .library(name: "VinDatabase", targets: ["VinDatabase"]),
  ],
  targets: [
    .binaryTarget(
      name: "VinKit",
      url: "https://github.com/parkr-app/vin-ios/releases/download/0.1.0/VinKit-0.1.0.xcframework.zip",
      checksum: "5db184259da42744634ce956b09c1f696212834b68713f902492321d46a57de0"
    ),
    .target(
      name: "VinDatabase",
      dependencies: ["VinKit"],
      resources: [.copy("vin-db.bin")]
    ),
  ]
)
