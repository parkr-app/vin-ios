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
      url: "https://github.com/parkr-app/vin-ios/releases/download/0.1.1/VinKit-0.1.1.xcframework.zip",
      checksum: "bae4ea4e8a2bcaac29e0f07a1e12a85312716218b1ca7d46914a090e1a59d4c8"
    ),
    .target(
      name: "VinDatabase",
      dependencies: ["VinKit"],
      resources: [.copy("vin-db.bin")]
    ),
  ]
)
