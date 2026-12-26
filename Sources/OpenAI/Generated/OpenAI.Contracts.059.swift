public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI.Path.Organization {
    public struct Roles: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var roles: OpenAI.Path.Organization.Roles { .init(contract: contract) }
}

extension OpenAI.Path.Organization.Roles {
    public func list(
        limit: Int64? = nil,
        after: String? = nil,
        order: OpenAIContracts1.Organization.Roles.Request.ListQuery.Order? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.PublicRoleListResource {
        try await self.contract.organization.roles.list(OpenAIContracts1.Organization.Roles.Request.ListQuery(limit: limit, after: after, order: order))
    }

    public func create(roleName: String, permissions: [String], description: String? = nil) async throws(OpenAI.Failure) -> OpenAI.Role {
        try await self.contract.organization.roles.create(OpenAIContracts1.Organization.Roles.Request.Create(roleName: roleName, permissions: permissions, description: description))
    }
}
