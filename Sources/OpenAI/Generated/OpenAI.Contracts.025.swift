public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI.Path {
    public struct Files: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var files: OpenAI.Path.Files { .init(contract: contract) }
}

extension OpenAI.Path.Files {
    public func get(
        purpose: String? = nil,
        limit: Int64? = nil,
        order: OpenAIContracts3.Files.Request.GetQueryQuery.Order? = nil,
        after: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ListFilesResponse {
        try await self.contract.files.get(OpenAIContracts3.Files.Request.GetQueryQuery(purpose: purpose, limit: limit, order: order, after: after))
    }

    public func create(
        file: HTTP.Body.Multipart.File,
        purpose: OpenAIContracts3.Files.Request.Create.Values.Purpose,
        expiresAfter: OpenAI.FileExpirationAfterForm? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.OpenAIFile {
        try await self.contract.files.create(OpenAIContracts3.Files.Request.Create(file: file, purpose: purpose, expiresAfter: expiresAfter))
    }
}
