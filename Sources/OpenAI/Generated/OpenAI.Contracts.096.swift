import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Organization {
    public struct Invite: Sendable {
        package let contract: OpenAIContracts.API
        package let inviteId: String
    }
}

extension OpenAI.Path.Organization {
    public func invite(_ inviteId: String) -> OpenAI.Path.Organization.Invite { .init(contract: contract, inviteId: inviteId) }
}

extension OpenAI.Path.Organization.Invite {
    public func get() async throws(OpenAI.Failure) -> OpenAI.Invite { try await self.contract.organization.invites.get(inviteId: self.inviteId) }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.InviteDeleteResponse { try await self.contract.organization.invites.delete(inviteId: self.inviteId) }
}
