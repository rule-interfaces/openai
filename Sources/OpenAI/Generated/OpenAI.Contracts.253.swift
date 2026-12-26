import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.VectorStore.File {
    public struct Content: Sendable {
        package let contract: OpenAIContracts.API
        package let vectorStoreId: String
        package let fileId: String
    }
}

extension OpenAI.Path.VectorStore.File {
    public var content: OpenAI.Path.VectorStore.File.Content { .init(contract: contract, vectorStoreId: vectorStoreId, fileId: fileId) }
}

extension OpenAI.Path.VectorStore.File.Content {
    public func get() async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileContentResponse {
        try await self.contract.vectorStores.files.content.get(vectorStoreId: self.vectorStoreId, fileId: self.fileId)
    }
}
