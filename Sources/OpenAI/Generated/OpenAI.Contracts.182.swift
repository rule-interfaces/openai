public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension OpenAI.Path {
    public struct Files: Sendable {
        let contract: OpenAI.API
        public func get(
            purpose: String? = nil,
            limit: Int64? = nil,
            order: OpenAI.API.Files.Request.GetQueryQuery.Order? = nil,
            after: String? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.ListFilesResponse {
            try await self.contract.files.get(OpenAI.API.Files.Request.GetQueryQuery(purpose: purpose, limit: limit, order: order, after: after))
        }
        public func create(
            file: HTTP.Body.Multipart.File,
            purpose: OpenAI.API.Files.Request.Create.Values.Purpose,
            expiresAfter: OpenAI.API.Files.Request.Create.Values.ExpiresAfter? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.OpenAIFile { try await self.contract.files.create(OpenAI.API.Files.Request.Create(file: file, purpose: purpose, expiresAfter: expiresAfter)) }
    }
}
