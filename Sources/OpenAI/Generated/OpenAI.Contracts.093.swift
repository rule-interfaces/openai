public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Organization.Group {
    public struct Users: Sendable {
        package let contract: OpenAIContracts.API
        package let groupId: String
    }
}

extension OpenAI.Path.Organization.Group {
    public var users: OpenAI.Path.Organization.Group.Users { .init(contract: contract, groupId: groupId) }
}

extension OpenAI.Path.Organization.Group.Users {
    public func list(
        limit: Int64? = nil,
        after: String? = nil,
        order: OpenAIContracts1.Organization.Groups.Users.Request.ListQuery.Order? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.UserListResource {
        try await self.contract.organization.groups.users.list(groupId: self.groupId, OpenAIContracts1.Organization.Groups.Users.Request.ListQuery(limit: limit, after: after, order: order))
    }

    public func create(userId: String) async throws(OpenAI.Failure) -> OpenAI.GroupUserAssignment {
        try await self.contract.organization.groups.users.create(groupId: self.groupId, OpenAIContracts1.Organization.Groups.Users.Request.Create(userId: userId))
    }
}
