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
    .package(url: "https://github.com/wisebirds/nestads-partner-ios-sdk-core", from: "0.0.1"),
    .package(url: "https://github.com/adfit/adfit-spm.git", from: "3.22.2")
  ],
  targets: [
    .binaryTarget(
      name: "NestAdsPartnerAdFit",
      url: "https://github.com/wisebirds/nestads-partner-ios-sdk-adfit/releases/download/0.0.1/NestAdsPartnerAdFit.xcframework.zip",
      checksum: "ad1d84f65f3e5d6b348675ec2aebf640266274ca213199cd6be1efba8dd52b30"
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
