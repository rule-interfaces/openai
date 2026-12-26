public import Byte
import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.File {
    public struct Content: Sendable {
        package let contract: OpenAIContracts.API
        package let fileId: String
    }
}

extension OpenAI.Path.File {
    public var content: OpenAI.Path.File.Content { .init(contract: contract, fileId: fileId) }
}

extension OpenAI.Path.File.Content {
    public func get() async throws(OpenAI.Failure) -> [Byte] { try await self.contract.files.content.get(fileId: self.fileId) }
}
