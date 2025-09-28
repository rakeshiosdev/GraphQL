// @generated
// This file was automatically generated and should not be edited.

import ApolloTestSupport
import MySchema

public class LaunchConnection: MockObject {
  public static let objectType: ApolloAPI.Object = MySchema.Objects.LaunchConnection
  public static let _mockFields = MockFields()
  public typealias MockValueCollectionType = Array<Mock<LaunchConnection>>

  public struct MockFields {
    @Field<[Launch?]>("launches") public var launches
  }
}

public extension Mock where O == LaunchConnection {
  convenience init(
    launches: [Mock<Launch>?] = []
  ) {
    self.init()
    _setList(launches, for: \.launches)
  }
}
