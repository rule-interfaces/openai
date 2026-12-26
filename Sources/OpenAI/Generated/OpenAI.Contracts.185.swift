public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path.Agents.Environment {
    public struct Files: Sendable {
        package let contract: OpenAIContracts.API
        package let environmentId: String
    }
}

extension OpenAI.Path.Agents.Environment {
    public var files: OpenAI.Path.Agents.Environment.Files { .init(contract: contract, environmentId: environmentId) }
}

extension OpenAI.Path.Agents.Environment.Files {
    public func get(
        path: String? = nil,
        limit: Int64? = nil,
        order: OpenAIContracts4.Agents.Environments.Files.Request.GetQuery.Order? = nil,
        page: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.EnvironmentFileListResource {
        try await self.contract.agents.environments.files.get(
            environmentId: self.environmentId,
            OpenAIContracts4.Agents.Environments.Files.Request.GetQuery(path: path, limit: limit, order: order, page: page)
        )
    }

    public func update(_ request: OpenAI.HostedEnvironmentFileParam) async throws(OpenAI.Failure) -> OpenAI.EnvironmentFileResource {
        try await self.contract.agents.environments.files.update(environmentId: self.environmentId, request)
    }
}
