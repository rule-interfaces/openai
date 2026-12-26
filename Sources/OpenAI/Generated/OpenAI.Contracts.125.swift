import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Organization {
    public struct Role: Sendable {
        package let contract: OpenAIContracts.API
        package let roleId: String
    }
}

extension OpenAI.Path.Organization {
    public func role(_ roleId: String) -> OpenAI.Path.Organization.Role { .init(contract: contract, roleId: roleId) }
}

extension OpenAI.Path.Organization.Role {
    public func get() async throws(OpenAI.Failure) -> OpenAI.Role { try await self.contract.organization.roles.get(roleId: self.roleId) }

    public func update(permissions: [String]? = nil, description: String? = nil, roleName: String? = nil) async throws(OpenAI.Failure) -> OpenAI.Role {
        try await self.contract.organization.roles.update(
            roleId: self.roleId,
            OpenAIContracts1.Organization.Roles.Request.Update(permissions: permissions, description: description, roleName: roleName)
        )
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.RoleDeletedResource { try await self.contract.organization.roles.delete(roleId: self.roleId) }
}
