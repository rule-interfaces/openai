import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Organization {
    public struct User: Sendable {
        package let contract: OpenAIContracts.API
        package let userId: String
    }
}

extension OpenAI.Path.Organization {
    public func user(_ userId: String) -> OpenAI.Path.Organization.User { .init(contract: contract, userId: userId) }
}

extension OpenAI.Path.Organization.User {
    public func get() async throws(OpenAI.Failure) -> OpenAI.User { try await self.contract.organization.users.get(userId: self.userId) }

    public func update(role: String? = nil, roleId: String? = nil, technicalLevel: String? = nil, developerPersona: String? = nil) async throws(OpenAI.Failure) -> OpenAI.User {
        try await self.contract.organization.users.update(
            userId: self.userId,
            OpenAIContracts1.Organization.Users.Request.Update(role: role, roleId: roleId, technicalLevel: technicalLevel, developerPersona: developerPersona)
        )
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.UserDeleteResponse { try await self.contract.organization.users.delete(userId: self.userId) }
}
