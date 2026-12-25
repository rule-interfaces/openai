public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension OpenAI.Path {
    public struct ContentProvenanceChecks: Sendable {
        let contract: OpenAI.API
        public func create(file: HTTP.Body.Multipart.File) async throws(OpenAI.Failure) -> OpenAI.ProvenanceResource {
            try await self.contract.contentProvenanceChecks.create(OpenAI.API.ContentProvenanceChecks.Request.Create(file: file))
        }
    }
}
