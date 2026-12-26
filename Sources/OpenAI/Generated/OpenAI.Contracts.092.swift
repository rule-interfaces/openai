public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI.Path.Organization.Group {
    public struct Roles: Sendable {
        package let contract: OpenAIContracts.API
        package let groupId: String
    }
}

extension OpenAI.Path.Organization.Group {
    public var roles: OpenAI.Path.Organization.Group.Roles { .init(contract: contract, groupId: groupId) }
}

extension OpenAI.Path.Organization.Group.Roles {
    public func list(
        limit: Int64? = nil,
        after: String? = nil,
        order: OpenAIContracts1.Organization.Groups.Roles.Request.ListQuery.Order? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.RoleListResource {
        try await self.contract.organization.groups.roles.list(groupId: self.groupId, OpenAIContracts1.Organization.Groups.Roles.Request.ListQuery(limit: limit, after: after, order: order))
    }

    public func create(roleId: String) async throws(OpenAI.Failure) -> OpenAI.GroupRoleAssignment {
        try await self.contract.organization.groups.roles.create(groupId: self.groupId, OpenAIContracts1.Organization.Groups.Roles.Request.Create(roleId: roleId))
    }
}
