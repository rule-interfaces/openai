public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Organization.User {
    public struct Roles: Sendable {
        package let contract: OpenAIContracts.API
        package let userId: String
    }
}

extension OpenAI.Path.Organization.User {
    public var roles: OpenAI.Path.Organization.User.Roles { .init(contract: contract, userId: userId) }
}

extension OpenAI.Path.Organization.User.Roles {
    public func list(
        limit: Int64? = nil,
        after: String? = nil,
        order: OpenAIContracts1.Organization.Users.Roles.Request.ListQuery.Order? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.RoleListResource {
        try await self.contract.organization.users.roles.list(userId: self.userId, OpenAIContracts1.Organization.Users.Roles.Request.ListQuery(limit: limit, after: after, order: order))
    }

    public func create(roleId: String) async throws(OpenAI.Failure) -> OpenAI.UserRoleAssignment {
        try await self.contract.organization.users.roles.create(userId: self.userId, OpenAIContracts1.Organization.Users.Roles.Request.Create(roleId: roleId))
    }
}
