import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Organization.User {
    public struct Role: Sendable {
        package let contract: OpenAIContracts.API
        package let userId: String
        package let roleId: String
    }
}

extension OpenAI.Path.Organization.User {
    public func role(_ roleId: String) -> OpenAI.Path.Organization.User.Role { .init(contract: contract, userId: userId, roleId: roleId) }
}

extension OpenAI.Path.Organization.User.Role {
    public func get() async throws(OpenAI.Failure) -> OpenAI.AssignedRoleDetails { try await self.contract.organization.users.roles.get(userId: self.userId, roleId: self.roleId) }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedRoleAssignmentResource { try await self.contract.organization.users.roles.delete(userId: self.userId, roleId: self.roleId) }
}
