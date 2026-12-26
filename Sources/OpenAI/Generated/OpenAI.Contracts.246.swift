public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI.Path {
    public struct Upload: Sendable {
        package let contract: OpenAIContracts.API
        package let uploadId: String
    }
}

extension OpenAI.Path {
    public func upload(_ uploadId: String) -> OpenAI.Path.Upload { .init(contract: contract, uploadId: uploadId) }
}

extension OpenAI.Path.Upload {
    public func cancel() async throws(OpenAI.Failure) -> OpenAI.Upload { try await self.contract.uploads.cancel(uploadId: self.uploadId) }

    public func complete(partIds: [String], md5: String? = nil) async throws(OpenAI.Failure) -> OpenAI.Upload {
        try await self.contract.uploads.complete(uploadId: self.uploadId, OpenAIContracts3.Uploads.Request.Complete(partIds: partIds, md5: md5))
    }

    public func parts(data: HTTP.Body.Multipart.File) async throws(OpenAI.Failure) -> OpenAI.UploadPart {
        try await self.contract.uploads.parts(uploadId: self.uploadId, OpenAIContracts3.Uploads.Request.Parts(data: data))
    }
}
