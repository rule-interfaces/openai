public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path.Organization {
    public struct Groups: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var groups: OpenAI.Path.Organization.Groups { .init(contract: contract) }
}

extension OpenAI.Path.Organization.Groups {
    public func list(limit: Int64? = nil, after: String? = nil, order: OpenAIContracts1.Organization.Groups.Request.ListQuery.Order? = nil) async throws(OpenAI.Failure) -> OpenAI.GroupListResource {
        try await self.contract.organization.groups.list(OpenAIContracts1.Organization.Groups.Request.ListQuery(limit: limit, after: after, order: order))
    }

    public func create(name: String) async throws(OpenAI.Failure) -> OpenAI.GroupResponse {
        try await self.contract.organization.groups.create(OpenAIContracts1.Organization.Groups.Request.Create(name: name))
    }
}
