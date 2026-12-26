public import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Container {
    public struct File: Sendable {
        package let contract: OpenAIContracts.API
        package let containerId: String
        package let fileId: String
    }
}

extension OpenAI.Path.Container {
    public func file(_ fileId: String) -> OpenAI.Path.Container.File { .init(contract: contract, containerId: containerId, fileId: fileId) }
}

extension OpenAI.Path.Container.File {
    public func get() async throws(OpenAI.Failure) -> OpenAI.ContainerFileResource { try await self.contract.containers.files.get(containerId: self.containerId, fileId: self.fileId) }

    public func delete() async throws(OpenAI.Failure) -> OpenAIContracts2.Containers.Files.Reply.Delete {
        try await self.contract.containers.files.delete(containerId: self.containerId, fileId: self.fileId)
    }
}
