// swift-tools-version:5.9

import PackageDescription

let package = Package(
  name: "MySchema",
  platforms: [
    .iOS(.v12),
    .macOS(.v10_14),
    .tvOS(.v12),
    .watchOS(.v5),
  ],
  products: [
    .library(name: "MySchema", targets: ["MySchema"]),
    .library(name: "SchemaTestMocks", targets: ["SchemaTestMocks"]),
  ],
  dependencies: [
    .package(url: "https://github.com/apollographql/apollo-ios", exact: "1.23.0"),
  ],
  targets: [
    .target(
      name: "MySchema",
      dependencies: [
        .product(name: "ApolloAPI", package: "apollo-ios"),
      ],
      path: "./Sources"
    ),
    .target(
      name: "SchemaTestMocks",
      dependencies: [
        .product(name: "ApolloTestSupport", package: "apollo-ios"),
        .target(name: "MySchema"),
      ],
      path: "./SchemaTestMocks"
    ),
  ]
)
