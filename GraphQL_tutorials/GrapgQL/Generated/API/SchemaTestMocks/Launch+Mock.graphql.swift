// @generated
// This file was automatically generated and should not be edited.

import ApolloTestSupport
import MySchema

public class Launch: MockObject {
  public static let objectType: ApolloAPI.Object = MySchema.Objects.Launch
  public static let _mockFields = MockFields()
  public typealias MockValueCollectionType = Array<Mock<Launch>>

  public struct MockFields {
    @Field<MySchema.ID>("id") public var id
    @Field<String>("site") public var site
  }
}

public extension Mock where O == Launch {
  convenience init(
    id: MySchema.ID = "",
    site: String? = nil
  ) {
    self.init()
    _setScalar(id, for: \.id)
    _setScalar(site, for: \.site)
  }
}
