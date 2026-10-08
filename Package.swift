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
    .package(url: "https://github.com/wisebirds/nestads-partner-ios-sdk-core", from: "1.0.0"),
    .package(url: "https://github.com/adfit/adfit-spm.git", from: "3.22.2")
  ],
  targets: [
    .binaryTarget(
      name: "NestAdsPartnerAdFit",
      url: "https://github.com/wisebirds/nestads-partner-ios-sdk-adfit/releases/download/1.0.0/NestAdsPartnerAdFit.xcframework.zip",
      checksum: "c51d4e54ca1e3900f65f0bfb76fc6dd510d6ded5b81bb8e0adb7dd2360767196"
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
