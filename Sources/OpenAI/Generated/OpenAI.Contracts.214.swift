public import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path.Container {
    public struct Files: Sendable {
        package let contract: OpenAIContracts.API
        package let containerId: String
    }
}

extension OpenAI.Path.Container {
    public var files: OpenAI.Path.Container.Files { .init(contract: contract, containerId: containerId) }
}

extension OpenAI.Path.Container.Files {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts2.Containers.Files.Request.ListQuery.Order? = nil,
        after: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ContainerFileListResource {
        try await self.contract.containers.files.list(containerId: self.containerId, OpenAIContracts2.Containers.Files.Request.ListQuery(limit: limit, order: order, after: after))
    }

    public func create(fileId: String? = nil, file: String? = nil) async throws(OpenAI.Failure) -> OpenAI.ContainerFileResource {
        try await self.contract.containers.files.create(containerId: self.containerId, OpenAIContracts2.Containers.Files.Request.Create(fileId: fileId, file: file))
    }
}
