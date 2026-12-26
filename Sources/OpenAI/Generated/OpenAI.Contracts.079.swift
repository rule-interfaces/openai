public import OpenAI_Contracts_2
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI.Path.Organization {
    public struct ExternalStorage: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var externalStorage: OpenAI.Path.Organization.ExternalStorage { .init(contract: contract) }
}

extension OpenAI.Path.Organization.ExternalStorage {
    public func list(
        projectId: String? = nil,
        after: String? = nil,
        order: OpenAIContracts2.Organization.ExternalStorage.Request.ListQuery.Order? = nil,
        limit: Int64? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ExternalStorageListResource {
        try await self.contract.organization.externalStorage.list(OpenAIContracts2.Organization.ExternalStorage.Request.ListQuery(projectId: projectId, after: after, order: order, limit: limit))
    }

    public func create(projectId: String, provider: OpenAIContracts2.Organization.ExternalStorage.Request.Create.Provider) async throws(OpenAI.Failure) -> OpenAI.ExternalStorageCreateResource {
        try await self.contract.organization.externalStorage.create(OpenAIContracts2.Organization.ExternalStorage.Request.Create(projectId: projectId, provider: provider))
    }
}
