public import Byte
import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Container.File {
    public struct Content: Sendable {
        package let contract: OpenAIContracts.API
        package let containerId: String
        package let fileId: String
    }
}

extension OpenAI.Path.Container.File {
    public var content: OpenAI.Path.Container.File.Content { .init(contract: contract, containerId: containerId, fileId: fileId) }
}

extension OpenAI.Path.Container.File.Content {
    public func get() async throws(OpenAI.Failure) -> [Byte] { try await self.contract.containers.files.content.get(containerId: self.containerId, fileId: self.fileId) }
}
