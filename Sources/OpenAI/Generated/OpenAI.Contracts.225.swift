import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path {
    public struct File: Sendable {
        package let contract: OpenAIContracts.API
        package let fileId: String
    }
}

extension OpenAI.Path {
    public func file(_ fileId: String) -> OpenAI.Path.File { .init(contract: contract, fileId: fileId) }
}

extension OpenAI.Path.File {
    public func get() async throws(OpenAI.Failure) -> OpenAI.OpenAIFile { try await self.contract.files.get(fileId: self.fileId) }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeleteFileResponse { try await self.contract.files.delete(fileId: self.fileId) }
}
