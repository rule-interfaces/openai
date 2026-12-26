import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path {
    public struct Organization: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var organization: OpenAI.Path.Organization { .init(contract: contract) }
}

extension OpenAI.Path.Organization {
    public func get() async throws(OpenAI.Failure) -> OpenAI.TypedOrganizationResource { try await self.contract.organization.get() }

    public func update(title: String? = nil, description: String? = nil) async throws(OpenAI.Failure) -> OpenAI.TypedOrganizationResource {
        try await self.contract.organization.update(OpenAIContracts5.Organization.Request.Update(title: title, description: description))
    }
}
