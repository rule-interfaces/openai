import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Organization.Group {
    public struct User: Sendable {
        package let contract: OpenAIContracts.API
        package let groupId: String
        package let userId: String
    }
}

extension OpenAI.Path.Organization.Group {
    public func user(_ userId: String) -> OpenAI.Path.Organization.Group.User { .init(contract: contract, groupId: groupId, userId: userId) }
}

extension OpenAI.Path.Organization.Group.User {
    public func get() async throws(OpenAI.Failure) -> OpenAI.GroupMemberUser { try await self.contract.organization.groups.users.get(groupId: self.groupId, userId: self.userId) }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.GroupUserDeletedResource { try await self.contract.organization.groups.users.delete(groupId: self.groupId, userId: self.userId) }
}
