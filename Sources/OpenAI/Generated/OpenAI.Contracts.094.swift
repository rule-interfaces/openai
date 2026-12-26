import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Organization.Group {
    public struct Role: Sendable {
        package let contract: OpenAIContracts.API
        package let groupId: String
        package let roleId: String
    }
}

extension OpenAI.Path.Organization.Group {
    public func role(_ roleId: String) -> OpenAI.Path.Organization.Group.Role { .init(contract: contract, groupId: groupId, roleId: roleId) }
}

extension OpenAI.Path.Organization.Group.Role {
    public func get() async throws(OpenAI.Failure) -> OpenAI.AssignedRoleDetails { try await self.contract.organization.groups.roles.get(groupId: self.groupId, roleId: self.roleId) }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedRoleAssignmentResource { try await self.contract.organization.groups.roles.delete(groupId: self.groupId, roleId: self.roleId) }
}
