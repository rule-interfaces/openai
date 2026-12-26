import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Organization {
    public struct Group: Sendable {
        package let contract: OpenAIContracts.API
        package let groupId: String
    }
}

extension OpenAI.Path.Organization {
    public func group(_ groupId: String) -> OpenAI.Path.Organization.Group { .init(contract: contract, groupId: groupId) }
}

extension OpenAI.Path.Organization.Group {
    public func get() async throws(OpenAI.Failure) -> OpenAI.GroupResponse { try await self.contract.organization.groups.get(groupId: self.groupId) }

    public func update(name: String) async throws(OpenAI.Failure) -> OpenAI.GroupResourceWithSuccess {
        try await self.contract.organization.groups.update(groupId: self.groupId, OpenAIContracts1.Organization.Groups.Request.Update(name: name))
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.GroupDeletedResource { try await self.contract.organization.groups.delete(groupId: self.groupId) }
}
