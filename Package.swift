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
    .package(url: "https://github.com/wisebirds/nestads-partner-ios-sdk-core", from: "1.4.0"),
    .package(url: "https://github.com/adfit/adfit-spm.git", from: "3.22.7")
  ],
  targets: [
    .binaryTarget(
      name: "NestAdsPartnerAdFit",
      url: "https://github.com/wisebirds/nestads-partner-ios-sdk-adfit/releases/download/1.2.0/NestAdsPartnerAdFit.xcframework.zip",
      checksum: "d4b38632adf691b44ae5bf3ca0f84db35573f65b951a77a61bff92628be653c8"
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
