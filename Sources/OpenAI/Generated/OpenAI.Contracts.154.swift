public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path {
    public struct ContentProvenanceChecks: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var contentProvenanceChecks: OpenAI.Path.ContentProvenanceChecks { .init(contract: contract) }
}

extension OpenAI.Path.ContentProvenanceChecks {
    public func create(file: HTTP.Body.Multipart.File) async throws(OpenAI.Failure) -> OpenAI.ProvenanceResource {
        try await self.contract.contentProvenanceChecks.create(OpenAIContracts4.ContentProvenanceChecks.Request.Create(file: file))
    }
}
