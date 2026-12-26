import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Organization {
    public struct Users: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var users: OpenAI.Path.Organization.Users { .init(contract: contract) }
}

extension OpenAI.Path.Organization.Users {
    public func list(limit: Int64? = nil, after: String? = nil, emails: [String]? = nil) async throws(OpenAI.Failure) -> OpenAI.UserListResponse {
        try await self.contract.organization.users.list(OpenAIContracts1.Organization.Users.Request.ListQuery(limit: limit, after: after, emails: emails))
    }
}
