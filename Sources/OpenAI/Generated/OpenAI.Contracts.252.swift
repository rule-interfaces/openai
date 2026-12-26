public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.VectorStore {
    public struct File: Sendable {
        package let contract: OpenAIContracts.API
        package let vectorStoreId: String
        package let fileId: String
    }
}

extension OpenAI.Path.VectorStore {
    public func file(_ fileId: String) -> OpenAI.Path.VectorStore.File { .init(contract: contract, vectorStoreId: vectorStoreId, fileId: fileId) }
}

extension OpenAI.Path.VectorStore.File {
    public func get() async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileObject { try await self.contract.vectorStores.files.get(vectorStoreId: self.vectorStoreId, fileId: self.fileId) }

    public func update(attributes: [String: OpenAIContracts3.VectorStores.Files.Request.Update.Attributes]? = nil) async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileObject {
        try await self.contract.vectorStores.files.update(vectorStoreId: self.vectorStoreId, fileId: self.fileId, OpenAIContracts3.VectorStores.Files.Request.Update(attributes: attributes))
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeleteVectorStoreFileResponse {
        try await self.contract.vectorStores.files.delete(vectorStoreId: self.vectorStoreId, fileId: self.fileId)
    }
}
