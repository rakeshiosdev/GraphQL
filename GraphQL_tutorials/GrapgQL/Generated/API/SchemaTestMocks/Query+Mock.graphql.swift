// @generated
// This file was automatically generated and should not be edited.

import ApolloTestSupport
import MySchema

public class Query: MockObject {
  public static let objectType: ApolloAPI.Object = MySchema.Objects.Query
  public static let _mockFields = MockFields()
  public typealias MockValueCollectionType = Array<Mock<Query>>

  public struct MockFields {
    @Field<LaunchConnection>("launches") public var launches
  }
}

public extension Mock where O == Query {
  convenience init(
    launches: Mock<LaunchConnection> = Mock<LaunchConnection>()
  ) {
    self.init()
    _setEntity(launches, for: \.launches)
  }
}
