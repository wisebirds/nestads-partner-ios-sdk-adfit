// swift-tools-version:5.9
import PackageDescription
let package = Package(
  name: "NestAdsPartnerAdFit",
  platforms: [
    .iOS(.v15)
  ],
  products: [
    .library(
      name: "NestAdsPartnerAdFit",
      targets: ["NestAdsPartnerAdFitWrapper"]
    )
  ],
  dependencies: [
    .package(url: "https://github.com/wisebirds/nestads-partner-ios-sdk-core", from: "1.1.0"),
    .package(url: "https://github.com/adfit/adfit-spm.git", from: "3.22.2")
  ],
  targets: [
    .binaryTarget(
      name: "NestAdsPartnerAdFit",
      url: "https://github.com/wisebirds/nestads-partner-ios-sdk-adfit/releases/download/1.1.0/NestAdsPartnerAdFit.xcframework.zip",
      checksum: "3c1d181893cda270b41c12ac2ad032e65fe339599a401a566c9545fc9a2b0874"
    ),
    .target(
      name: "NestAdsPartnerAdFitWrapper",
      dependencies: [
        "NestAdsPartnerAdFit",
        .product(name: "NestAdsPartnerCore", package: "nestads-partner-ios-sdk-core"),
        .product(name: "AdFitSDK", package: "adfit-spm")
      ],
      path: "Sources/Wrapper"
    )
  ]
)
