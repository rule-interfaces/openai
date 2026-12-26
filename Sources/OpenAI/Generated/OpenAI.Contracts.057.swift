public import HTTP
public import HTTP_Router_Reply
public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI.Path.Organization {
    public struct Invites: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var invites: OpenAI.Path.Organization.Invites { .init(contract: contract) }
}

extension OpenAI.Path.Organization.Invites {
    public func list(limit: Int64? = nil, after: String? = nil) async throws(OpenAI.Failure) -> OpenAI.InviteListResponse {
        try await self.contract.organization.invites.list(OpenAIContracts1.Organization.Invites.Request.ListQuery(limit: limit, after: after))
    }

    public func create(
        email: String,
        role: OpenAIContracts1.Organization.Invites.Request.Create.Role,
        projects: [OpenAIContracts1.Organization.Invites.Request.Create.Projects]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.Invite {
        try await self.contract.organization.invites.create(OpenAIContracts1.Organization.Invites.Request.Create(email: email, role: role, projects: projects)).body
    }

    public func createReply(
        email: String,
        role: OpenAIContracts1.Organization.Invites.Request.Create.Role,
        projects: [OpenAIContracts1.Organization.Invites.Request.Create.Projects]? = nil
    ) async throws(OpenAI.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, OpenAI.Invite> {
        try await self.contract.organization.invites.create(OpenAIContracts1.Organization.Invites.Request.Create(email: email, role: role, projects: projects))
    }
}
