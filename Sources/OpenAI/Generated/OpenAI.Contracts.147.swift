public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path {
    public struct Uploads: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var uploads: OpenAI.Path.Uploads { .init(contract: contract) }
}

extension OpenAI.Path.Uploads {
    public func create(
        filename: String,
        purpose: OpenAIContracts3.Uploads.Request.Create.Purpose,
        bytes: Int64,
        mimeType: String,
        expiresAfter: OpenAI.FileExpirationAfter? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.Upload {
        try await self.contract.uploads.create(OpenAIContracts3.Uploads.Request.Create(filename: filename, purpose: purpose, bytes: bytes, mimeType: mimeType, expiresAfter: expiresAfter))
    }
}
