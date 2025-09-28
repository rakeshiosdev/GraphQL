// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public final class LaunchListQuery: GraphQLQuery {
  public static let operationName: String = "LaunchList"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    operationIdentifier: "352020b8bea08d27bc4d0f0a1f516af35870d0b61aed64163219ab01e88bea4e",
    definition: .init(
      #"query LaunchList { launches { __typename launches { __typename id site } } }"#
    ))

  public init() {}

  public struct Data: MySchema.SelectionSet {
    public let __data: DataDict
    public init(_dataDict: DataDict) { __data = _dataDict }

    public static var __parentType: any ApolloAPI.ParentType { MySchema.Objects.Query }
    public static var __selections: [ApolloAPI.Selection] { [
      .field("launches", Launches.self),
    ] }

    public var launches: Launches { __data["launches"] }

    /// Launches
    public struct Launches: MySchema.SelectionSet {
      public let __data: DataDict
      public init(_dataDict: DataDict) { __data = _dataDict }

      public static var __parentType: any ApolloAPI.ParentType { MySchema.Objects.LaunchConnection }
      public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("launches", [Launch?].self),
      ] }

      public var launches: [Launch?] { __data["launches"] }

      /// Launches.Launch
      public struct Launch: MySchema.SelectionSet {
        public let __data: DataDict
        public init(_dataDict: DataDict) { __data = _dataDict }

        public static var __parentType: any ApolloAPI.ParentType { MySchema.Objects.Launch }
        public static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("id", MySchema.ID.self),
          .field("site", String?.self),
        ] }

        public var id: MySchema.ID { __data["id"] }
        public var site: String? { __data["site"] }
      }
    }
  }
}
